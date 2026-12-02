//! Facet computation with witness caching.
//!
//! Replaces the two-call brave/cautious computation with one solve call that
//! yields real answer sets (witnesses), caches them as bitsets, and adds a
//! clause after each model that forces the next model to settle at least one
//! still-open facet (missing positive or negative witness).
//!
//! Later steps reuse cached models: only old facets are re-checked, and cached
//! models consistent with the new route settle many of them without solving.

use clingo::{control, ClingoError, Control, Model, Part, SolveMode, SolverLiteral, Symbol, TruthValue};
use std::collections::{HashMap, HashSet};

// ---------------------------------------------------------------- bitsets ---

#[derive(Clone, Debug)]
pub struct Bits(Vec<u64>);

impl Bits {
    pub fn new(n: usize) -> Self {
        Bits(vec![0; (n + 63) / 64])
    }
    #[inline]
    pub fn set(&mut self, i: usize) {
        self.0[i / 64] |= 1 << (i % 64);
    }
    #[inline]
    pub fn get(&self, i: usize) -> bool {
        self.0[i / 64] >> (i % 64) & 1 == 1
    }
}

// ----------------------------------------------------------------- engine ---

/// name of the optional heuristic externals, see `FacetEngine::prefer`.
const PREFER: &str = "prefer";

pub struct FacetEngine {
    /// `None` only while a solve is running (clingo-rs `solve` consumes the control).
    ctl: Option<Control>,
    /// tracked atoms, indexed 0..n.
    pub atoms: Vec<Symbol>,
    lits: Vec<SolverLiteral>,
    /// per tracked atom `p(X..)`: literal of the external `prefer(X..)`, if declared.
    /// Set true before a solve when the atom still lacks a positive witness, so that
    /// `#heuristic p(X..) : prefer(X..). [_, true]` (with `--heuristic=Domain`)
    /// steers the solver towards models that settle many open atoms at once.
    prefer: Vec<Option<SolverLiteral>>,
    // keep a mapping from atom to index for fast lookup of tracked atoms.
    index: HashMap<Symbol, usize>,
    /// cached answer sets, one bitset per model over tracked atoms.
    pub models: Vec<Bits>,
    /// costs of cached answer sets, one per model.
    pub model_costs: Vec<i64>,
    /// statistics of the last `facets` call.
    pub last_solver_models: usize,
    pub last_cache_hits: usize,
}

pub struct FacetResult {
    pub facets: Vec<usize>,
    pub best_cost: Option<i64>
}

fn improve(best: &mut Option<i64>, cost: i64) {
    *best = Some(best.map_or(cost, |b| b.min(cost)));
}

impl FacetEngine {
    /// `args` should be the clingo arguments fasb received. "0" is appended so
    /// that enumeration is not cut off after the first model.
    /// `keep` decides which atoms are tracked (e.g. only shown predicates);
    /// pass `|_| true` to track all non-fact atoms.
    pub fn new(
        program: &String,
        args: &[String],
        keep: impl Fn(&Symbol) -> bool,
    ) -> Result<Self, ClingoError> {
        let mut args = args.to_vec();
        args.push("--models=0".to_string());
        args.push("--opt-mode=enum".to_string());
        let mut ctl: clingo::GenericControl<clingo::defaults::Non, clingo::defaults::Non, clingo::defaults::Non, clingo::defaults::Non> = control(args)?;
        ctl.add("base", &[], program)?;
        ctl.ground(&[Part::new("base", vec![])?])?;

        let mut atoms = vec![];
        let mut lits = vec![];
        let mut index: HashMap<Symbol, usize> = HashMap::new();
        // `prefer/n` externals, keyed by their arguments
        let mut prefer_ext: HashMap<Vec<Symbol>, SolverLiteral> = HashMap::new();
        for a in ctl.symbolic_atoms()?.iter()? {
            // Facts are cautious consequences: never facets.
            if a.is_fact()? {
                continue;
            }
            let s = a.symbol()?;
            if a.is_external()? && matches!(s.name(), Ok(PREFER)) {
                // add prefer externals 
                prefer_ext.insert(s.arguments()?, a.literal()?);
                continue;
            }
            if !keep(&s) {
                continue;
            }
            index.insert(s, atoms.len());
            atoms.push(s);
            lits.push(a.literal()?);
        }
        let prefer = atoms
            .iter()
            .map(|s| s.arguments().ok().and_then(|args| prefer_ext.get(&args).copied()))
            .collect();

        Ok(FacetEngine {
            ctl: Some(ctl),
            atoms,
            lits,
            prefer,
            index,
            models: vec![],
            model_costs: vec![],
            last_solver_models: 0,
            last_cache_hits: 0,
        })
    }


pub fn consequences(
    &mut self,
    route: &[SolverLiteral],
    kind: &str,
    ) -> Option<Vec<Symbol>> {
        let mut ctl = self.ctl.take()?;
        ctl.configuration_mut()
            .map(|c| {
                c.root()
                    .and_then(|rk| c.map_at(rk, "solve.enum_mode"))
                    .map(|sk| c.value_set(sk, kind))
                    .ok()
            })
            .ok()?;

        let mut xs = vec![];
        let mut handle = ctl.solve(clingo::SolveMode::YIELD, route).ok()?;

        while let Ok(Some(ys)) = handle.model() {
            xs = ys.symbols(clingo::ShowType::SHOWN).ok()?;
            handle.resume().ok()?;
        }
        let mut ctl = handle.close().ok()?;
        ctl.configuration_mut()
            .map(|c| {
                c.root()
                    .and_then(|rk| c.map_at(rk, "solve.enum_mode"))
                    .map(|sk| c.value_set(sk, "auto"))
                    .ok()
            })
            .ok()?;
        self.ctl = Some(ctl);

        Some(xs)
    }

    pub fn init_facets(&mut self, route: &[SolverLiteral]) -> Result<FacetResult, ClingoError> {
        // facets = brave \ cautious, restricted to tracked atoms
        let failed = || ClingoError::FFIError {
            msg: "computing brave/cautious consequences failed",
        };
        let bcs = self.consequences(route, "brave").ok_or_else(failed)?;
        if bcs.is_empty() {
            // unsatisfiable (or nothing shown): no facets
            return Ok(FacetResult { facets: vec![], best_cost: None });
        }
        let ccs: HashSet<Symbol> = self
            .consequences(route, "cautious")
            .ok_or_else(failed)?
            .into_iter()
            .collect();
        let facets = bcs
            .iter()
            .filter(|s| !ccs.contains(s))
            .filter_map(|s| self.index.get(s).copied())
            .collect();
        Ok(FacetResult { facets, best_cost: None })
    }


    pub fn facets(
        &mut self,
        route: &Vec<String>,
        candidates: Option<&Vec<String>>,
    ) -> Result<FacetResult, ClingoError> {
        let open: Vec<usize> = match candidates {
            // unparsable or untracked candidates are skipped.
            Some(c) => c
                .iter()
                .filter_map(|s| clingo::parse_term(s).ok())
                .filter_map(|sym| self.index.get(&sym).copied())
                .collect(),
            None => (0..self.atoms.len()).collect(),
        };
        let n = self.atoms.len();
        // witness model ids; usize::MAX = none yet
        let mut pos = vec![usize::MAX; n];
        let mut neg = vec![usize::MAX; n];
        let mut satisfiable = false;
        let mut best_cost: Option<i64> = None;
        // A parse error is returned to the caller; atoms that parse but are
        // not tracked (e.g. facts) are skipped.
        let mut indexed_route: Vec<(usize, bool)> = Vec::with_capacity(route.len());
        for s in route {
            let (name, positive) = match s.strip_prefix('~') {
                Some(rest) => (rest, false),
                None => (s.as_str(), true),
            };
            let sym = clingo::parse_term(name)?;
            if let Some(&i) = self.index.get(&sym) {
                indexed_route.push((i, positive));
            }
        }

        // settle facets from the cache
        self.last_cache_hits = 0;
        for (id, m) in self.models.iter().enumerate() {
            if !Self::consistent(m, &indexed_route) {
                continue;
            }
            satisfiable = true;
            improve(&mut best_cost, self.model_costs[id]);
            for &a in &open {
                if m.get(a) {
                    if pos[a] == usize::MAX {
                        pos[a] = id;
                        self.last_cache_hits += 1;
                    }
                } else if neg[a] == usize::MAX {
                    neg[a] = id;
                    self.last_cache_hits += 1;
                }
            }
        }

        // still open facets require a solve call
        let unsettled = |pos: &[usize], neg: &[usize]| -> Vec<(usize, bool)> {
            let mut c = vec![];
            for &a in &open {
                if pos[a] == usize::MAX {
                    c.push((a, true));
                }
                if neg[a] == usize::MAX {
                    c.push((a, false));
                }
            }
            c
        };

        // ask clingo for models
        self.last_solver_models = 0;
        let mut missing: Vec<(usize, bool)> = unsettled(&pos, &neg);
        if !missing.is_empty() {
            // route = assumptions
            let assumptions: Vec<SolverLiteral> =
                indexed_route.iter().map(|&l| self.solver_lit(l)).collect();
            let mut ctl: clingo::GenericControl<clingo::defaults::Non, clingo::defaults::Non, clingo::defaults::Non, clingo::defaults::Non> = self.ctl.take().ok_or(ClingoError::FFIError {
                msg: "control lost after an earlier failed solve",
            })?;
            // prefer atoms that still lack a positive witness.
            // heuristic statement will steer clingo to find models that settle many open facets at once.
            // externals are fixed for the whole solve call.
            let mut open_pos_wit = vec![false; n];
            for &(a, p) in &missing {
                if p {
                    open_pos_wit[a] = true;
                }
            }
            for (i, lit) in self.prefer.iter().enumerate() {
                if let Some(lit) = *lit {
                    let v = if open_pos_wit[i] { TruthValue::True } else { TruthValue::False };
                    if let Err(e) = ctl.assign_external(lit, v) {
                        self.ctl = Some(ctl); // never lose the control
                        return Err(e);
                    }
                }
            }
            let mut handle: clingo::GenericSolveHandle<clingo::defaults::Non, clingo::defaults::Non, clingo::defaults::Non, clingo::defaults::Non, clingo::defaults::Non> = ctl.solve(SolveMode::YIELD, &assumptions)?;
            // run the enumeration in a closure so an error inside it does not
            // skip `close()`: the control must always be put back into `self`.
            let mut enumerate = || -> Result<(), ClingoError> {
            loop {
                let model = match handle.model()? {
                    Some(m) => m,
                    None => break,
                };
                satisfiable = true;
                self.last_solver_models += 1;

                // new model is represented by a bitset over tracked atoms
                let mut bits = Bits::new(n);
                for i in 0..n {
                    if model.is_true(self.lits[i])? {
                        bits.set(i);
                    }
                }
                
                // let the answer set be a pos/neg witness for the atoms
                let id = self.models.len();
                for &(a, p) in &missing {
                    if bits.get(a) == p {
                        if p {
                            pos[a] = id;
                        } else {
                            neg[a] = id;
                        }
                    }
                }
                self.models.push(bits);
                let cost = model.cost()?.first().copied().unwrap_or(0);
                self.model_costs.push(cost);
                improve(&mut best_cost, cost);
                missing = unsettled(&pos, &neg);
                // stop if all facets are settled
                if missing.is_empty() {
                    break;
                }
                let clause: Vec<SolverLiteral> =
                    missing.iter().map(|&l| self.solver_lit(l)).collect();
                add_clause_during_search(model, &clause)?;
                handle.resume()?;
            }
            Ok(())
            };
            let outcome = enumerate();
            self.ctl = Some(handle.close()?);
            outcome?;
        }

        // facets = atoms with both witnesses.
        let mut facets = vec![];
        for &a in &open {
            if pos[a] != usize::MAX && neg[a] != usize::MAX {
                facets.push(a);
            }
        }
        Ok(FacetResult {
            facets:facets, best_cost:best_cost
        })
    }

    fn solver_lit(&self, (i, pos): (usize,bool)) -> SolverLiteral {
        if pos {
            self.lits[i]
        } else {
            self.lits[i].negate()
        }
    }

    fn consistent(m: &Bits, route: &[(usize,bool)]) -> bool {
        route.iter().all(|&(i, pos)| m.get(i) == pos)
    }
}

/// Add a clause to the running search, like `model.context()?.add_clause(clause)`.
///
/// Workaround: clingo-rs 0.7.3 (and 0.8.0) `Model::context()` passes a null
/// out-pointer to `clingo_model_context`, which segfaults. This calls the C API
/// directly with a valid out-pointer.
fn add_clause_during_search(model: &Model, clause: &[SolverLiteral]) -> Result<(), ClingoError> {
    let lits: Vec<clingo_sys::clingo_literal_t> =
        clause.iter().map(|l| l.get_integer()).collect();
    let mut ctl: *mut clingo_sys::clingo_solve_control_t = std::ptr::null_mut();
    // SAFETY: `Model` is a newtype around `clingo_model_t` and clingo-rs creates
    // `&Model` by casting the C model pointer, so the address is the C model.
    let m = model as *const Model as *const clingo_sys::clingo_model_t;
    unsafe {
        if !clingo_sys::clingo_model_context(m, &mut ctl) || ctl.is_null() {
            return Err(ClingoError::FFIError {
                msg: "clingo_model_context() failed",
            });
        }
        if !clingo_sys::clingo_solve_control_add_clause(ctl, lits.as_ptr(), lits.len()) {
            return Err(ClingoError::FFIError {
                msg: "clingo_solve_control_add_clause() failed",
            });
        }
    }
    Ok(())
}
