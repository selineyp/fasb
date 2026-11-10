#const horizon=1.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Horizon, must be defined externally
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

time(0..horizon).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Establish initial state
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

holds(Variable, Value, 0) :- initialState(Variable, Value).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Compute derived predicates
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% conjunctive preconditions
satisfied(DerivedPredicate, type(and), T) :- derivedPredicate(DerivedPredicate, type(and)), holds(Variable, Value, T) : precondition(DerivedPredicate, type(and), Variable, Value); time(T).

% disjunctive preconditions
satisfied(DerivedPredicate, type(or), T) :- precondition(DerivedPredicate, type(or), Variable, Value), holds(Variable, Value, T), time(T).

holds(DerivedVariable, Value, T) :- satisfied(DerivedPredicate, Type, T), postcondition(DerivedPredicate, Type, effect(unconditional), DerivedVariable, Value).

holds(derivedVariable(DerivedVariable), value(DerivedVariable, false), T) :- derivedVariable(DerivedVariable), not holds(derivedVariable(DerivedVariable), value(DerivedVariable, true), T), time(T).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Perform actions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

1 {occurs(Action, T) : action(Action)} 1 :- time(T), T > 0.

% Check preconditions
:- occurs(Action, T), precondition(Action, Variable, Value), not holds(Variable, Value, T - 1).

% Apply effects
caused(Variable, Value, T) :-
	occurs(Action, T),
	postcondition(Action, Effect, Variable, Value),
	holds(VariablePre, ValuePre, T - 1) : precondition(Effect, VariablePre, ValuePre).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Inertia rules
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

modified(Variable, T) :- caused(Variable, Value, T).

holds(Variable, Value, T) :- caused(Variable, Value, T).
holds(variable(V), Value, T) :- holds(variable(V), Value, T - 1), not modified(variable(V), T), time(T).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Variables and mutex groups
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Check that variables have unique values
:- variable(Variable), not 1 {holds(Variable, Value, T) : contains(Variable, Value)} 1, time(T).

% Check mutexes
:- mutexGroup(MutexGroup), not {holds(Variable, Value, T) : contains(MutexGroup, Variable, Value)} 1, time(T).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Verify that goal is met
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

:- goal(Variable, Value), not holds(Variable, Value, horizon).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Shows all 'occurs' atoms.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

#show occurs/2.
%%%%%%% partial plan encoding
:- not occurs(action(("pick-up-rack","jig0002","factory_trailer_1","rack00","fside","bside","n25","n05","n30")), 12).
% feature requirements
requires(feature(actionCosts)).

% variables
variable(variable(0)).
contains(variable(0), value("processed-flight(beluga1)", true)).
contains(variable(0), value("processed-flight(beluga2)", true)).
contains(variable(0), value("processed-flight(beluga3)", true)).

variable(variable(1)).
contains(variable(1), value("to_load(typed, slot0, beluga3)", true)).
contains(variable(1), value("to_load(typed, slot0, beluga3)", false)).

variable(variable(2)).
contains(variable(2), value("to_load(typee, slot0, beluga2)", true)).
contains(variable(2), value("to_load(typee, slot0, beluga2)", false)).

variable(variable(3)).
contains(variable(3), value("to_deliver(dummy-jig, pl1)", true)).
contains(variable(3), value("to_deliver(jig0001, pl1)", true)).

variable(variable(4)).
contains(variable(4), value("size(jig0002, n18)", true)).
contains(variable(4), value("size(jig0002, n25)", true)).

variable(variable(5)).
contains(variable(5), value("empty(hangar1)", true)).
contains(variable(5), value("empty(hangar1)", false)).

variable(variable(6)).
contains(variable(6), value("empty(hangar2)", true)).
contains(variable(6), value("empty(hangar2)", false)).

variable(variable(7)).
contains(variable(7), value("to_deliver(dummy-jig, pl2)", true)).
contains(variable(7), value("to_deliver(jig0002, pl2)", true)).

variable(variable(8)).
contains(variable(8), value("empty(hangar3)", true)).
contains(variable(8), value("empty(hangar3)", false)).

variable(variable(9)).
contains(variable(9), value("free-space(rack00, n05)", true)).
contains(variable(9), value("free-space(rack00, n12)", true)).
contains(variable(9), value("free-space(rack00, n30)", true)).

variable(variable(10)).
contains(variable(10), value("empty(rack00)", true)).
contains(variable(10), value("empty(rack00)", false)).

variable(variable(11)).
contains(variable(11), value("next-to(jig0001, jig0003, bside)", true)).
contains(variable(11), value("next-to(jig0001, jig0003, bside)", false)).

variable(variable(12)).
contains(variable(12), value("next-to(jig0003, jig0001, fside)", true)).
contains(variable(12), value("next-to(jig0003, jig0001, fside)", false)).

variable(variable(13)).
contains(variable(13), value("next-to(jig0001, jig0003, fside)", true)).
contains(variable(13), value("next-to(jig0001, jig0003, fside)", false)).

variable(variable(14)).
contains(variable(14), value("next-to(jig0003, jig0001, bside)", true)).
contains(variable(14), value("next-to(jig0003, jig0001, bside)", false)).

variable(variable(15)).
contains(variable(15), value("next-to(jig0001, jig0002, bside)", true)).
contains(variable(15), value("next-to(jig0001, jig0002, bside)", false)).

variable(variable(16)).
contains(variable(16), value("next-to(jig0002, jig0001, fside)", true)).
contains(variable(16), value("next-to(jig0002, jig0001, fside)", false)).

variable(variable(17)).
contains(variable(17), value("in(jig0001, beluga2)", true)).
contains(variable(17), value("in(jig0001, beluga_trailer_1)", true)).
contains(variable(17), value("in(jig0001, beluga_trailer_2)", true)).
contains(variable(17), value("in(jig0001, factory_trailer_1)", true)).
contains(variable(17), value("in(jig0001, factory_trailer_2)", true)).
contains(variable(17), value("in(jig0001, hangar1)", true)).
contains(variable(17), value("in(jig0001, hangar2)", true)).
contains(variable(17), value("in(jig0001, hangar3)", true)).
contains(variable(17), value("in(jig0001, rack01)", true)).

variable(variable(18)).
contains(variable(18), value("next-to(jig0001, jig0002, fside)", true)).
contains(variable(18), value("next-to(jig0001, jig0002, fside)", false)).

variable(variable(19)).
contains(variable(19), value("next-to(jig0002, jig0001, bside)", true)).
contains(variable(19), value("next-to(jig0002, jig0001, bside)", false)).

variable(variable(20)).
contains(variable(20), value("in(jig0003, beluga3)", true)).
contains(variable(20), value("in(jig0003, beluga_trailer_1)", true)).
contains(variable(20), value("in(jig0003, beluga_trailer_2)", true)).
contains(variable(20), value("in(jig0003, factory_trailer_1)", true)).
contains(variable(20), value("in(jig0003, factory_trailer_2)", true)).
contains(variable(20), value("in(jig0003, rack01)", true)).

variable(variable(21)).
contains(variable(21), value("next-to(jig0002, jig0003, bside)", true)).
contains(variable(21), value("next-to(jig0002, jig0003, bside)", false)).

variable(variable(22)).
contains(variable(22), value("next-to(jig0003, jig0002, fside)", true)).
contains(variable(22), value("next-to(jig0003, jig0002, fside)", false)).

variable(variable(23)).
contains(variable(23), value("next-to(jig0002, jig0003, fside)", true)).
contains(variable(23), value("next-to(jig0002, jig0003, fside)", false)).

variable(variable(24)).
contains(variable(24), value("next-to(jig0003, jig0002, bside)", true)).
contains(variable(24), value("next-to(jig0003, jig0002, bside)", false)).

variable(variable(25)).
contains(variable(25), value("clear(jig0001, bside)", true)).
contains(variable(25), value("clear(jig0001, bside)", false)).

variable(variable(26)).
contains(variable(26), value("clear(jig0001, fside)", true)).
contains(variable(26), value("clear(jig0001, fside)", false)).

variable(variable(27)).
contains(variable(27), value("clear(jig0003, bside)", true)).
contains(variable(27), value("clear(jig0003, bside)", false)).

variable(variable(28)).
contains(variable(28), value("clear(jig0003, fside)", true)).
contains(variable(28), value("clear(jig0003, fside)", false)).

variable(variable(29)).
contains(variable(29), value("empty(beluga_trailer_1)", true)).
contains(variable(29), value("empty(beluga_trailer_1)", false)).

variable(variable(30)).
contains(variable(30), value("empty(beluga_trailer_2)", true)).
contains(variable(30), value("empty(beluga_trailer_2)", false)).

variable(variable(31)).
contains(variable(31), value("empty(factory_trailer_1)", true)).
contains(variable(31), value("empty(factory_trailer_1)", false)).

variable(variable(32)).
contains(variable(32), value("empty(factory_trailer_2)", true)).
contains(variable(32), value("empty(factory_trailer_2)", false)).

variable(variable(33)).
contains(variable(33), value("empty(rack01)", true)).
contains(variable(33), value("empty(rack01)", false)).

variable(variable(34)).
contains(variable(34), value("clear(jig0002, bside)", true)).
contains(variable(34), value("clear(jig0002, bside)", false)).

variable(variable(35)).
contains(variable(35), value("clear(jig0002, fside)", true)).
contains(variable(35), value("clear(jig0002, fside)", false)).

variable(variable(36)).
contains(variable(36), value("in(jig0002, beluga1)", true)).
contains(variable(36), value("in(jig0002, beluga3)", true)).
contains(variable(36), value("in(jig0002, beluga_trailer_1)", true)).
contains(variable(36), value("in(jig0002, beluga_trailer_2)", true)).
contains(variable(36), value("in(jig0002, factory_trailer_1)", true)).
contains(variable(36), value("in(jig0002, factory_trailer_2)", true)).
contains(variable(36), value("in(jig0002, hangar1)", true)).
contains(variable(36), value("in(jig0002, hangar2)", true)).
contains(variable(36), value("in(jig0002, hangar3)", true)).
contains(variable(36), value("in(jig0002, rack00)", true)).
contains(variable(36), value("in(jig0002, rack01)", true)).

variable(variable(37)).
contains(variable(37), value("free-space(rack01, n00)", true)).
contains(variable(37), value("free-space(rack01, n04)", true)).
contains(variable(37), value("free-space(rack01, n07)", true)).
contains(variable(37), value("free-space(rack01, n11)", true)).
contains(variable(37), value("free-space(rack01, n14)", true)).
contains(variable(37), value("free-space(rack01, n18)", true)).
contains(variable(37), value("free-space(rack01, n25)", true)).
contains(variable(37), value("free-space(rack01, n32)", true)).
contains(variable(37), value("free-space(rack01, n36)", true)).

variable(variable(38)).
contains(variable(38), value("to_unload(dummy-jig, beluga3)", true)).
contains(variable(38), value("to_unload(jig0003, beluga3)", true)).

variable(variable(39)).
contains(variable(39), value("to_unload(dummy-jig, beluga1)", true)).
contains(variable(39), value("to_unload(jig0002, beluga1)", true)).

variable(variable(40)).
contains(variable(40), value("to_load(dummy-type, dummy-slot, beluga2)", true)).
contains(variable(40), value("to_load(dummy-type, dummy-slot, beluga2)", false)).

variable(variable(41)).
contains(variable(41), value("empty(jig0001)", true)).
contains(variable(41), value("empty(jig0001)", false)).

variable(variable(42)).
contains(variable(42), value("empty(jig0002)", true)).
contains(variable(42), value("empty(jig0002)", false)).

variable(variable(43)).
contains(variable(43), value("to_load(dummy-type, dummy-slot, beluga3)", true)).
contains(variable(43), value("to_load(dummy-type, dummy-slot, beluga3)", false)).

% actions
action(action(("beluga-complete", "beluga1", "beluga2"))).
precondition(action(("beluga-complete", "beluga1", "beluga2")), variable(39), value("to_unload(dummy-jig, beluga1)", true)).
precondition(action(("beluga-complete", "beluga1", "beluga2")), variable(0), value("processed-flight(beluga1)", true)).
postcondition(action(("beluga-complete", "beluga1", "beluga2")), effect(unconditional), variable(0), value("processed-flight(beluga2)", true)).
costs(action(("beluga-complete", "beluga1", "beluga2")), 1).

action(action(("beluga-complete", "beluga2", "beluga3"))).
precondition(action(("beluga-complete", "beluga2", "beluga3")), variable(40), value("to_load(dummy-type, dummy-slot, beluga2)", true)).
precondition(action(("beluga-complete", "beluga2", "beluga3")), variable(0), value("processed-flight(beluga2)", true)).
postcondition(action(("beluga-complete", "beluga2", "beluga3")), effect(unconditional), variable(0), value("processed-flight(beluga3)", true)).
costs(action(("beluga-complete", "beluga2", "beluga3")), 1).

action(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar1", "pl1", "n32", "n32"))).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar1", "pl1", "n32", "n32")), variable(5), value("empty(hangar1)", true)).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar1", "pl1", "n32", "n32")), variable(17), value("in(jig0001, factory_trailer_1)", true)).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar1", "pl1", "n32", "n32")), variable(3), value("to_deliver(jig0001, pl1)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar1", "pl1", "n32", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar1", "pl1", "n32", "n32")), effect(unconditional), variable(5), value("empty(hangar1)", false)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar1", "pl1", "n32", "n32")), effect(unconditional), variable(41), value("empty(jig0001)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar1", "pl1", "n32", "n32")), effect(unconditional), variable(17), value("in(jig0001, hangar1)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar1", "pl1", "n32", "n32")), effect(unconditional), variable(3), value("to_deliver(dummy-jig, pl1)", true)).
costs(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar1", "pl1", "n32", "n32")), 1).

action(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar2", "pl1", "n32", "n32"))).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar2", "pl1", "n32", "n32")), variable(6), value("empty(hangar2)", true)).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar2", "pl1", "n32", "n32")), variable(17), value("in(jig0001, factory_trailer_1)", true)).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar2", "pl1", "n32", "n32")), variable(3), value("to_deliver(jig0001, pl1)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar2", "pl1", "n32", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar2", "pl1", "n32", "n32")), effect(unconditional), variable(6), value("empty(hangar2)", false)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar2", "pl1", "n32", "n32")), effect(unconditional), variable(41), value("empty(jig0001)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar2", "pl1", "n32", "n32")), effect(unconditional), variable(17), value("in(jig0001, hangar2)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar2", "pl1", "n32", "n32")), effect(unconditional), variable(3), value("to_deliver(dummy-jig, pl1)", true)).
costs(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar2", "pl1", "n32", "n32")), 1).

action(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar3", "pl1", "n32", "n32"))).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar3", "pl1", "n32", "n32")), variable(8), value("empty(hangar3)", true)).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar3", "pl1", "n32", "n32")), variable(17), value("in(jig0001, factory_trailer_1)", true)).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar3", "pl1", "n32", "n32")), variable(3), value("to_deliver(jig0001, pl1)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar3", "pl1", "n32", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar3", "pl1", "n32", "n32")), effect(unconditional), variable(8), value("empty(hangar3)", false)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar3", "pl1", "n32", "n32")), effect(unconditional), variable(41), value("empty(jig0001)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar3", "pl1", "n32", "n32")), effect(unconditional), variable(17), value("in(jig0001, hangar3)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar3", "pl1", "n32", "n32")), effect(unconditional), variable(3), value("to_deliver(dummy-jig, pl1)", true)).
costs(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_1", "hangar3", "pl1", "n32", "n32")), 1).

action(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar1", "pl1", "n32", "n32"))).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar1", "pl1", "n32", "n32")), variable(5), value("empty(hangar1)", true)).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar1", "pl1", "n32", "n32")), variable(17), value("in(jig0001, factory_trailer_2)", true)).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar1", "pl1", "n32", "n32")), variable(3), value("to_deliver(jig0001, pl1)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar1", "pl1", "n32", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar1", "pl1", "n32", "n32")), effect(unconditional), variable(5), value("empty(hangar1)", false)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar1", "pl1", "n32", "n32")), effect(unconditional), variable(41), value("empty(jig0001)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar1", "pl1", "n32", "n32")), effect(unconditional), variable(17), value("in(jig0001, hangar1)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar1", "pl1", "n32", "n32")), effect(unconditional), variable(3), value("to_deliver(dummy-jig, pl1)", true)).
costs(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar1", "pl1", "n32", "n32")), 1).

action(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar2", "pl1", "n32", "n32"))).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar2", "pl1", "n32", "n32")), variable(6), value("empty(hangar2)", true)).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar2", "pl1", "n32", "n32")), variable(17), value("in(jig0001, factory_trailer_2)", true)).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar2", "pl1", "n32", "n32")), variable(3), value("to_deliver(jig0001, pl1)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar2", "pl1", "n32", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar2", "pl1", "n32", "n32")), effect(unconditional), variable(6), value("empty(hangar2)", false)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar2", "pl1", "n32", "n32")), effect(unconditional), variable(41), value("empty(jig0001)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar2", "pl1", "n32", "n32")), effect(unconditional), variable(17), value("in(jig0001, hangar2)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar2", "pl1", "n32", "n32")), effect(unconditional), variable(3), value("to_deliver(dummy-jig, pl1)", true)).
costs(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar2", "pl1", "n32", "n32")), 1).

action(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar3", "pl1", "n32", "n32"))).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar3", "pl1", "n32", "n32")), variable(8), value("empty(hangar3)", true)).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar3", "pl1", "n32", "n32")), variable(17), value("in(jig0001, factory_trailer_2)", true)).
precondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar3", "pl1", "n32", "n32")), variable(3), value("to_deliver(jig0001, pl1)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar3", "pl1", "n32", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar3", "pl1", "n32", "n32")), effect(unconditional), variable(8), value("empty(hangar3)", false)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar3", "pl1", "n32", "n32")), effect(unconditional), variable(41), value("empty(jig0001)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar3", "pl1", "n32", "n32")), effect(unconditional), variable(17), value("in(jig0001, hangar3)", true)).
postcondition(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar3", "pl1", "n32", "n32")), effect(unconditional), variable(3), value("to_deliver(dummy-jig, pl1)", true)).
costs(action(("deliver-to-hangar", "jig0001", "dummy-jig", "factory_trailer_2", "hangar3", "pl1", "n32", "n32")), 1).

action(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n18", "n18"))).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n18", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n18", "n18")), variable(5), value("empty(hangar1)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n18", "n18")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n18", "n18")), variable(7), value("to_deliver(jig0002, pl2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n18", "n18")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n18", "n18")), effect(unconditional), variable(5), value("empty(hangar1)", false)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n18", "n18")), effect(unconditional), variable(42), value("empty(jig0002)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n18", "n18")), effect(unconditional), variable(36), value("in(jig0002, hangar1)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n18", "n18")), effect(unconditional), variable(7), value("to_deliver(dummy-jig, pl2)", true)).
costs(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n18", "n18")), 1).

action(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n25", "n18"))).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n25", "n18")), variable(5), value("empty(hangar1)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n25", "n18")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n25", "n18")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n25", "n18")), variable(7), value("to_deliver(jig0002, pl2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n25", "n18")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n25", "n18")), effect(unconditional), variable(5), value("empty(hangar1)", false)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n25", "n18")), effect(unconditional), variable(42), value("empty(jig0002)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n25", "n18")), effect(unconditional), variable(36), value("in(jig0002, hangar1)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n25", "n18")), effect(unconditional), variable(4), value("size(jig0002, n18)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n25", "n18")), effect(unconditional), variable(7), value("to_deliver(dummy-jig, pl2)", true)).
costs(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar1", "pl2", "n25", "n18")), 1).

action(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n18", "n18"))).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n18", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n18", "n18")), variable(6), value("empty(hangar2)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n18", "n18")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n18", "n18")), variable(7), value("to_deliver(jig0002, pl2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n18", "n18")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n18", "n18")), effect(unconditional), variable(6), value("empty(hangar2)", false)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n18", "n18")), effect(unconditional), variable(42), value("empty(jig0002)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n18", "n18")), effect(unconditional), variable(36), value("in(jig0002, hangar2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n18", "n18")), effect(unconditional), variable(7), value("to_deliver(dummy-jig, pl2)", true)).
costs(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n18", "n18")), 1).

action(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n25", "n18"))).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n25", "n18")), variable(6), value("empty(hangar2)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n25", "n18")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n25", "n18")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n25", "n18")), variable(7), value("to_deliver(jig0002, pl2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n25", "n18")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n25", "n18")), effect(unconditional), variable(6), value("empty(hangar2)", false)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n25", "n18")), effect(unconditional), variable(42), value("empty(jig0002)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n25", "n18")), effect(unconditional), variable(36), value("in(jig0002, hangar2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n25", "n18")), effect(unconditional), variable(4), value("size(jig0002, n18)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n25", "n18")), effect(unconditional), variable(7), value("to_deliver(dummy-jig, pl2)", true)).
costs(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar2", "pl2", "n25", "n18")), 1).

action(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n18", "n18"))).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n18", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n18", "n18")), variable(8), value("empty(hangar3)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n18", "n18")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n18", "n18")), variable(7), value("to_deliver(jig0002, pl2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n18", "n18")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n18", "n18")), effect(unconditional), variable(8), value("empty(hangar3)", false)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n18", "n18")), effect(unconditional), variable(42), value("empty(jig0002)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n18", "n18")), effect(unconditional), variable(36), value("in(jig0002, hangar3)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n18", "n18")), effect(unconditional), variable(7), value("to_deliver(dummy-jig, pl2)", true)).
costs(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n18", "n18")), 1).

action(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n25", "n18"))).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n25", "n18")), variable(8), value("empty(hangar3)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n25", "n18")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n25", "n18")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n25", "n18")), variable(7), value("to_deliver(jig0002, pl2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n25", "n18")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n25", "n18")), effect(unconditional), variable(8), value("empty(hangar3)", false)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n25", "n18")), effect(unconditional), variable(42), value("empty(jig0002)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n25", "n18")), effect(unconditional), variable(36), value("in(jig0002, hangar3)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n25", "n18")), effect(unconditional), variable(4), value("size(jig0002, n18)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n25", "n18")), effect(unconditional), variable(7), value("to_deliver(dummy-jig, pl2)", true)).
costs(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_1", "hangar3", "pl2", "n25", "n18")), 1).

action(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n18", "n18"))).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n18", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n18", "n18")), variable(5), value("empty(hangar1)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n18", "n18")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n18", "n18")), variable(7), value("to_deliver(jig0002, pl2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n18", "n18")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n18", "n18")), effect(unconditional), variable(5), value("empty(hangar1)", false)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n18", "n18")), effect(unconditional), variable(42), value("empty(jig0002)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n18", "n18")), effect(unconditional), variable(36), value("in(jig0002, hangar1)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n18", "n18")), effect(unconditional), variable(7), value("to_deliver(dummy-jig, pl2)", true)).
costs(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n18", "n18")), 1).

action(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n25", "n18"))).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n25", "n18")), variable(5), value("empty(hangar1)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n25", "n18")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n25", "n18")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n25", "n18")), variable(7), value("to_deliver(jig0002, pl2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n25", "n18")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n25", "n18")), effect(unconditional), variable(5), value("empty(hangar1)", false)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n25", "n18")), effect(unconditional), variable(42), value("empty(jig0002)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n25", "n18")), effect(unconditional), variable(36), value("in(jig0002, hangar1)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n25", "n18")), effect(unconditional), variable(4), value("size(jig0002, n18)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n25", "n18")), effect(unconditional), variable(7), value("to_deliver(dummy-jig, pl2)", true)).
costs(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar1", "pl2", "n25", "n18")), 1).

action(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n18", "n18"))).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n18", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n18", "n18")), variable(6), value("empty(hangar2)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n18", "n18")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n18", "n18")), variable(7), value("to_deliver(jig0002, pl2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n18", "n18")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n18", "n18")), effect(unconditional), variable(6), value("empty(hangar2)", false)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n18", "n18")), effect(unconditional), variable(42), value("empty(jig0002)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n18", "n18")), effect(unconditional), variable(36), value("in(jig0002, hangar2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n18", "n18")), effect(unconditional), variable(7), value("to_deliver(dummy-jig, pl2)", true)).
costs(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n18", "n18")), 1).

action(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n25", "n18"))).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n25", "n18")), variable(6), value("empty(hangar2)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n25", "n18")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n25", "n18")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n25", "n18")), variable(7), value("to_deliver(jig0002, pl2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n25", "n18")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n25", "n18")), effect(unconditional), variable(6), value("empty(hangar2)", false)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n25", "n18")), effect(unconditional), variable(42), value("empty(jig0002)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n25", "n18")), effect(unconditional), variable(36), value("in(jig0002, hangar2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n25", "n18")), effect(unconditional), variable(4), value("size(jig0002, n18)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n25", "n18")), effect(unconditional), variable(7), value("to_deliver(dummy-jig, pl2)", true)).
costs(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar2", "pl2", "n25", "n18")), 1).

action(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n18", "n18"))).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n18", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n18", "n18")), variable(8), value("empty(hangar3)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n18", "n18")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n18", "n18")), variable(7), value("to_deliver(jig0002, pl2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n18", "n18")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n18", "n18")), effect(unconditional), variable(8), value("empty(hangar3)", false)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n18", "n18")), effect(unconditional), variable(42), value("empty(jig0002)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n18", "n18")), effect(unconditional), variable(36), value("in(jig0002, hangar3)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n18", "n18")), effect(unconditional), variable(7), value("to_deliver(dummy-jig, pl2)", true)).
costs(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n18", "n18")), 1).

action(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n25", "n18"))).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n25", "n18")), variable(8), value("empty(hangar3)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n25", "n18")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n25", "n18")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n25", "n18")), variable(7), value("to_deliver(jig0002, pl2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n25", "n18")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n25", "n18")), effect(unconditional), variable(8), value("empty(hangar3)", false)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n25", "n18")), effect(unconditional), variable(42), value("empty(jig0002)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n25", "n18")), effect(unconditional), variable(36), value("in(jig0002, hangar3)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n25", "n18")), effect(unconditional), variable(4), value("size(jig0002, n18)", true)).
postcondition(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n25", "n18")), effect(unconditional), variable(7), value("to_deliver(dummy-jig, pl2)", true)).
costs(action(("deliver-to-hangar", "jig0002", "dummy-jig", "factory_trailer_2", "hangar3", "pl2", "n25", "n18")), 1).

action(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_1"))).
precondition(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_1")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_1")), variable(17), value("in(jig0001, hangar1)", true)).
postcondition(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_1")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_1")), effect(unconditional), variable(5), value("empty(hangar1)", true)).
postcondition(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_1")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_1)", true)).
costs(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_1")), 1).

action(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_2"))).
precondition(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_2")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_2")), variable(17), value("in(jig0001, hangar1)", true)).
postcondition(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_2")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_2")), effect(unconditional), variable(5), value("empty(hangar1)", true)).
postcondition(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_2")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_2)", true)).
costs(action(("get-from-hangar", "jig0001", "hangar1", "factory_trailer_2")), 1).

action(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_1"))).
precondition(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_1")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_1")), variable(17), value("in(jig0001, hangar2)", true)).
postcondition(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_1")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_1")), effect(unconditional), variable(6), value("empty(hangar2)", true)).
postcondition(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_1")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_1)", true)).
costs(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_1")), 1).

action(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_2"))).
precondition(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_2")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_2")), variable(17), value("in(jig0001, hangar2)", true)).
postcondition(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_2")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_2")), effect(unconditional), variable(6), value("empty(hangar2)", true)).
postcondition(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_2")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_2)", true)).
costs(action(("get-from-hangar", "jig0001", "hangar2", "factory_trailer_2")), 1).

action(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_1"))).
precondition(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_1")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_1")), variable(17), value("in(jig0001, hangar3)", true)).
postcondition(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_1")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_1")), effect(unconditional), variable(8), value("empty(hangar3)", true)).
postcondition(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_1")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_1)", true)).
costs(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_1")), 1).

action(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_2"))).
precondition(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_2")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_2")), variable(17), value("in(jig0001, hangar3)", true)).
postcondition(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_2")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_2")), effect(unconditional), variable(8), value("empty(hangar3)", true)).
postcondition(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_2")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_2)", true)).
costs(action(("get-from-hangar", "jig0001", "hangar3", "factory_trailer_2")), 1).

action(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_1"))).
precondition(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_1")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_1")), variable(36), value("in(jig0002, hangar1)", true)).
postcondition(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_1")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_1")), effect(unconditional), variable(5), value("empty(hangar1)", true)).
postcondition(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_1")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
costs(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_1")), 1).

action(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_2"))).
precondition(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_2")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_2")), variable(36), value("in(jig0002, hangar1)", true)).
postcondition(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_2")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_2")), effect(unconditional), variable(5), value("empty(hangar1)", true)).
postcondition(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_2")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
costs(action(("get-from-hangar", "jig0002", "hangar1", "factory_trailer_2")), 1).

action(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_1"))).
precondition(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_1")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_1")), variable(36), value("in(jig0002, hangar2)", true)).
postcondition(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_1")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_1")), effect(unconditional), variable(6), value("empty(hangar2)", true)).
postcondition(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_1")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
costs(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_1")), 1).

action(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_2"))).
precondition(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_2")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_2")), variable(36), value("in(jig0002, hangar2)", true)).
postcondition(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_2")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_2")), effect(unconditional), variable(6), value("empty(hangar2)", true)).
postcondition(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_2")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
costs(action(("get-from-hangar", "jig0002", "hangar2", "factory_trailer_2")), 1).

action(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_1"))).
precondition(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_1")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_1")), variable(36), value("in(jig0002, hangar3)", true)).
postcondition(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_1")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_1")), effect(unconditional), variable(8), value("empty(hangar3)", true)).
postcondition(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_1")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
costs(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_1")), 1).

action(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_2"))).
precondition(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_2")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_2")), variable(36), value("in(jig0002, hangar3)", true)).
postcondition(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_2")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_2")), effect(unconditional), variable(8), value("empty(hangar3)", true)).
postcondition(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_2")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
costs(action(("get-from-hangar", "jig0002", "hangar3", "factory_trailer_2")), 1).

action(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_1", "slot0", "dummy-slot"))).
precondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_1", "slot0", "dummy-slot")), variable(41), value("empty(jig0001)", true)).
precondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_1", "slot0", "dummy-slot")), variable(0), value("processed-flight(beluga2)", true)).
precondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_1", "slot0", "dummy-slot")), variable(17), value("in(jig0001, beluga_trailer_1)", true)).
precondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_1", "slot0", "dummy-slot")), variable(2), value("to_load(typee, slot0, beluga2)", true)).
postcondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_1", "slot0", "dummy-slot")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_1", "slot0", "dummy-slot")), effect(unconditional), variable(17), value("in(jig0001, beluga2)", true)).
postcondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_1", "slot0", "dummy-slot")), effect(unconditional), variable(40), value("to_load(dummy-type, dummy-slot, beluga2)", true)).
postcondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_1", "slot0", "dummy-slot")), effect(unconditional), variable(2), value("to_load(typee, slot0, beluga2)", false)).
costs(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_1", "slot0", "dummy-slot")), 1).

action(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_2", "slot0", "dummy-slot"))).
precondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_2", "slot0", "dummy-slot")), variable(41), value("empty(jig0001)", true)).
precondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_2", "slot0", "dummy-slot")), variable(0), value("processed-flight(beluga2)", true)).
precondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_2", "slot0", "dummy-slot")), variable(17), value("in(jig0001, beluga_trailer_2)", true)).
precondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_2", "slot0", "dummy-slot")), variable(2), value("to_load(typee, slot0, beluga2)", true)).
postcondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_2", "slot0", "dummy-slot")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_2", "slot0", "dummy-slot")), effect(unconditional), variable(17), value("in(jig0001, beluga2)", true)).
postcondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_2", "slot0", "dummy-slot")), effect(unconditional), variable(40), value("to_load(dummy-type, dummy-slot, beluga2)", true)).
postcondition(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_2", "slot0", "dummy-slot")), effect(unconditional), variable(2), value("to_load(typee, slot0, beluga2)", false)).
costs(action(("load-beluga", "jig0001", "typee", "dummy-type", "beluga2", "beluga_trailer_2", "slot0", "dummy-slot")), 1).

action(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_1", "slot0", "dummy-slot"))).
precondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_1", "slot0", "dummy-slot")), variable(42), value("empty(jig0002)", true)).
precondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_1", "slot0", "dummy-slot")), variable(0), value("processed-flight(beluga3)", true)).
precondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_1", "slot0", "dummy-slot")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
precondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_1", "slot0", "dummy-slot")), variable(1), value("to_load(typed, slot0, beluga3)", true)).
postcondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_1", "slot0", "dummy-slot")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_1", "slot0", "dummy-slot")), effect(unconditional), variable(36), value("in(jig0002, beluga3)", true)).
postcondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_1", "slot0", "dummy-slot")), effect(unconditional), variable(43), value("to_load(dummy-type, dummy-slot, beluga3)", true)).
postcondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_1", "slot0", "dummy-slot")), effect(unconditional), variable(1), value("to_load(typed, slot0, beluga3)", false)).
costs(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_1", "slot0", "dummy-slot")), 1).

action(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_2", "slot0", "dummy-slot"))).
precondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_2", "slot0", "dummy-slot")), variable(42), value("empty(jig0002)", true)).
precondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_2", "slot0", "dummy-slot")), variable(0), value("processed-flight(beluga3)", true)).
precondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_2", "slot0", "dummy-slot")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
precondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_2", "slot0", "dummy-slot")), variable(1), value("to_load(typed, slot0, beluga3)", true)).
postcondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_2", "slot0", "dummy-slot")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_2", "slot0", "dummy-slot")), effect(unconditional), variable(36), value("in(jig0002, beluga3)", true)).
postcondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_2", "slot0", "dummy-slot")), effect(unconditional), variable(43), value("to_load(dummy-type, dummy-slot, beluga3)", true)).
postcondition(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_2", "slot0", "dummy-slot")), effect(unconditional), variable(1), value("to_load(typed, slot0, beluga3)", false)).
costs(action(("load-beluga", "jig0002", "typed", "dummy-type", "beluga3", "beluga_trailer_2", "slot0", "dummy-slot")), 1).

action(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32"))).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(17), value("in(jig0001, beluga_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), 1).

action(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36"))).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(17), value("in(jig0001, beluga_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), 1).

action(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32"))).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(17), value("in(jig0001, beluga_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), 1).

action(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36"))).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(17), value("in(jig0001, beluga_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), 1).

action(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32"))).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), 1).

action(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36"))).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), 1).

action(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32"))).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), 1).

action(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36"))).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30")), variable(9), value("free-space(rack00, n12)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30")), variable(36), value("in(jig0002, rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30")), effect(unconditional), variable(10), value("empty(rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30")), effect(unconditional), variable(9), value("free-space(rack00, n30)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n18", "n12", "n30")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30")), variable(9), value("free-space(rack00, n05)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30")), variable(36), value("in(jig0002, rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30")), effect(unconditional), variable(10), value("empty(rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30")), effect(unconditional), variable(9), value("free-space(rack00, n30)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "fside", "n25", "n05", "n30")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(37), value("free-space(rack01, n14)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(37), value("free-space(rack01, n11)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30")), variable(9), value("free-space(rack00, n12)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30")), variable(36), value("in(jig0002, rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30")), effect(unconditional), variable(10), value("empty(rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30")), effect(unconditional), variable(9), value("free-space(rack00, n30)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n18", "n12", "n30")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30")), variable(9), value("free-space(rack00, n05)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30")), variable(36), value("in(jig0002, rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30")), effect(unconditional), variable(10), value("empty(rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30")), effect(unconditional), variable(9), value("free-space(rack00, n30)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "fside", "n25", "n05", "n30")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(37), value("free-space(rack01, n14)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), 1).

action(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36"))).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(37), value("free-space(rack01, n11)", true)).
precondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30")), variable(9), value("free-space(rack00, n12)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30")), variable(36), value("in(jig0002, rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30")), effect(unconditional), variable(10), value("empty(rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30")), effect(unconditional), variable(9), value("free-space(rack00, n30)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n18", "n12", "n30")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30")), variable(9), value("free-space(rack00, n05)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30")), variable(36), value("in(jig0002, rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30")), effect(unconditional), variable(10), value("empty(rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30")), effect(unconditional), variable(9), value("free-space(rack00, n30)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "bside", "n25", "n05", "n30")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(37), value("free-space(rack01, n14)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(37), value("free-space(rack01, n11)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30")), variable(9), value("free-space(rack00, n12)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30")), variable(36), value("in(jig0002, rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30")), effect(unconditional), variable(10), value("empty(rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30")), effect(unconditional), variable(9), value("free-space(rack00, n30)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n18", "n12", "n30")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30")), variable(9), value("free-space(rack00, n05)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30")), variable(36), value("in(jig0002, rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30")), effect(unconditional), variable(10), value("empty(rack00)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30")), effect(unconditional), variable(9), value("free-space(rack00, n30)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "bside", "n25", "n05", "n30")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(37), value("free-space(rack01, n14)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), 1).

action(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36"))).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(37), value("free-space(rack01, n11)", true)).
precondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), 1).

action(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32"))).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), 1).

action(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36"))).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), 1).

action(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32"))).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), 1).

action(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36"))).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), 1).

action(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32"))).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(20), value("in(jig0003, factory_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), 1).

action(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36"))).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(20), value("in(jig0003, factory_trailer_1)", true)).
costs(action(("pick-up-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), 1).

action(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32"))).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(20), value("in(jig0003, factory_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), 1).

action(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36"))).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(33), value("empty(rack01)", true)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(20), value("in(jig0003, factory_trailer_2)", true)).
costs(action(("pick-up-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), 1).

action(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00"))).
precondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), variable(17), value("in(jig0001, beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
costs(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), 1).

action(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04"))).
precondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), variable(17), value("in(jig0001, beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
costs(action(("put-down-rack", "jig0001", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), 1).

action(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00"))).
precondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), variable(17), value("in(jig0001, beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
costs(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), 1).

action(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04"))).
precondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), variable(17), value("in(jig0001, beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
costs(action(("put-down-rack", "jig0001", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), 1).

action(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00"))).
precondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), variable(17), value("in(jig0001, factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
costs(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), 1).

action(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04"))).
precondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), variable(17), value("in(jig0001, factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
costs(action(("put-down-rack", "jig0001", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), 1).

action(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00"))).
precondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), variable(17), value("in(jig0001, factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
costs(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), 1).

action(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04"))).
precondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), variable(17), value("in(jig0001, factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
costs(action(("put-down-rack", "jig0001", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n18", "n30", "n12"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n18", "n30", "n12")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n18", "n30", "n12")), variable(10), value("empty(rack00)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n18", "n30", "n12")), variable(9), value("free-space(rack00, n30)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n18", "n30", "n12")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n18", "n30", "n12")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n18", "n30", "n12")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n18", "n30", "n12")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n18", "n30", "n12")), effect(unconditional), variable(10), value("empty(rack00)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n18", "n30", "n12")), effect(unconditional), variable(9), value("free-space(rack00, n12)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n18", "n30", "n12")), effect(unconditional), variable(36), value("in(jig0002, rack00)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n18", "n30", "n12")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n25", "n30", "n05"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n25", "n30", "n05")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n25", "n30", "n05")), variable(10), value("empty(rack00)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n25", "n30", "n05")), variable(9), value("free-space(rack00, n30)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n25", "n30", "n05")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n25", "n30", "n05")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n25", "n30", "n05")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n25", "n30", "n05")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n25", "n30", "n05")), effect(unconditional), variable(10), value("empty(rack00)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n25", "n30", "n05")), effect(unconditional), variable(9), value("free-space(rack00, n05)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n25", "n30", "n05")), effect(unconditional), variable(36), value("in(jig0002, rack00)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack00", "bside", "n25", "n30", "n05")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n18", "n00"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n18", "n00")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n18", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n18", "n00")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n18", "n00")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n18", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n18", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n18", "n00")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n18", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n18", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n18", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n18", "n00")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n25", "n07"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n25", "n07")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n25", "n07")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n25", "n07")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n25", "n07")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n25", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n25", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n25", "n07")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n25", "n07")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n25", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n25", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n25", "n07")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n32", "n14"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n32", "n14")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n32", "n14")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n32", "n14")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n32", "n14")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n32", "n14")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n32", "n14")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n32", "n14")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n32", "n14")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n32", "n14")), effect(unconditional), variable(37), value("free-space(rack01, n14)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n32", "n14")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n32", "n14")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n36", "n18"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n36", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n36", "n18")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n36", "n18")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n36", "n18")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n36", "n18")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n36", "n18")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n36", "n18")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n36", "n18")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n36", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n36", "n18")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n18", "n36", "n18")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n25", "n00"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n25", "n00")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n25", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n25", "n00")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n25", "n00")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n25", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n25", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n25", "n00")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n25", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n25", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n25", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n25", "n00")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n32", "n07"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n32", "n07")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n32", "n07")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n32", "n07")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n32", "n07")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n32", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n32", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n32", "n07")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n32", "n07")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n32", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n32", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n32", "n07")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n36", "n11"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n36", "n11")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n36", "n11")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n36", "n11")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n36", "n11")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n36", "n11")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n36", "n11")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n36", "n11")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n36", "n11")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n36", "n11")), effect(unconditional), variable(37), value("free-space(rack01, n11)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n36", "n11")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_1", "rack01", "bside", "n25", "n36", "n11")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n18", "n30", "n12"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n18", "n30", "n12")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n18", "n30", "n12")), variable(10), value("empty(rack00)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n18", "n30", "n12")), variable(9), value("free-space(rack00, n30)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n18", "n30", "n12")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n18", "n30", "n12")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n18", "n30", "n12")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n18", "n30", "n12")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n18", "n30", "n12")), effect(unconditional), variable(10), value("empty(rack00)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n18", "n30", "n12")), effect(unconditional), variable(9), value("free-space(rack00, n12)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n18", "n30", "n12")), effect(unconditional), variable(36), value("in(jig0002, rack00)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n18", "n30", "n12")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n25", "n30", "n05"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n25", "n30", "n05")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n25", "n30", "n05")), variable(10), value("empty(rack00)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n25", "n30", "n05")), variable(9), value("free-space(rack00, n30)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n25", "n30", "n05")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n25", "n30", "n05")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n25", "n30", "n05")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n25", "n30", "n05")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n25", "n30", "n05")), effect(unconditional), variable(10), value("empty(rack00)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n25", "n30", "n05")), effect(unconditional), variable(9), value("free-space(rack00, n05)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n25", "n30", "n05")), effect(unconditional), variable(36), value("in(jig0002, rack00)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack00", "bside", "n25", "n30", "n05")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n18", "n00"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n18", "n00")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n18", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n18", "n00")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n18", "n00")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n18", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n18", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n18", "n00")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n18", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n18", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n18", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n18", "n00")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n25", "n07"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n25", "n07")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n25", "n07")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n25", "n07")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n25", "n07")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n25", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n25", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n25", "n07")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n25", "n07")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n25", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n25", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n25", "n07")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n32", "n14"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n32", "n14")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n32", "n14")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n32", "n14")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n32", "n14")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n32", "n14")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n32", "n14")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n32", "n14")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n32", "n14")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n32", "n14")), effect(unconditional), variable(37), value("free-space(rack01, n14)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n32", "n14")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n32", "n14")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n36", "n18"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n36", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n36", "n18")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n36", "n18")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n36", "n18")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n36", "n18")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n36", "n18")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n36", "n18")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n36", "n18")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n36", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n36", "n18")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n18", "n36", "n18")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n25", "n00"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n25", "n00")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n25", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n25", "n00")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n25", "n00")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n25", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n25", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n25", "n00")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n25", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n25", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n25", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n25", "n00")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n32", "n07"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n32", "n07")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n32", "n07")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n32", "n07")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n32", "n07")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n32", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n32", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n32", "n07")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n32", "n07")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n32", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n32", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n32", "n07")), 1).

action(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n36", "n11"))).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n36", "n11")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n36", "n11")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n36", "n11")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n36", "n11")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n36", "n11")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n36", "n11")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n36", "n11")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n36", "n11")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n36", "n11")), effect(unconditional), variable(37), value("free-space(rack01, n11)", true)).
postcondition(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n36", "n11")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "beluga_trailer_2", "rack01", "bside", "n25", "n36", "n11")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n18", "n30", "n12"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n18", "n30", "n12")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n18", "n30", "n12")), variable(10), value("empty(rack00)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n18", "n30", "n12")), variable(9), value("free-space(rack00, n30)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n18", "n30", "n12")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n18", "n30", "n12")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n18", "n30", "n12")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n18", "n30", "n12")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n18", "n30", "n12")), effect(unconditional), variable(10), value("empty(rack00)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n18", "n30", "n12")), effect(unconditional), variable(9), value("free-space(rack00, n12)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n18", "n30", "n12")), effect(unconditional), variable(36), value("in(jig0002, rack00)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n18", "n30", "n12")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n25", "n30", "n05"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n25", "n30", "n05")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n25", "n30", "n05")), variable(10), value("empty(rack00)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n25", "n30", "n05")), variable(9), value("free-space(rack00, n30)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n25", "n30", "n05")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n25", "n30", "n05")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n25", "n30", "n05")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n25", "n30", "n05")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n25", "n30", "n05")), effect(unconditional), variable(10), value("empty(rack00)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n25", "n30", "n05")), effect(unconditional), variable(9), value("free-space(rack00, n05)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n25", "n30", "n05")), effect(unconditional), variable(36), value("in(jig0002, rack00)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack00", "fside", "n25", "n30", "n05")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n18", "n00"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n18", "n00")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n18", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n18", "n00")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n18", "n00")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n18", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n18", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n18", "n00")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n18", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n18", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n18", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n18", "n00")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n25", "n07"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n25", "n07")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n25", "n07")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n25", "n07")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n25", "n07")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n25", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n25", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n25", "n07")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n25", "n07")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n25", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n25", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n25", "n07")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n32", "n14"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n32", "n14")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n32", "n14")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n32", "n14")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n32", "n14")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n32", "n14")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n32", "n14")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n32", "n14")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n32", "n14")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n32", "n14")), effect(unconditional), variable(37), value("free-space(rack01, n14)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n32", "n14")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n32", "n14")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n36", "n18"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n36", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n36", "n18")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n36", "n18")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n36", "n18")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n36", "n18")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n36", "n18")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n36", "n18")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n36", "n18")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n36", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n36", "n18")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n18", "n36", "n18")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n25", "n00"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n25", "n00")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n25", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n25", "n00")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n25", "n00")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n25", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n25", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n25", "n00")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n25", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n25", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n25", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n25", "n00")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n32", "n07"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n32", "n07")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n32", "n07")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n32", "n07")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n32", "n07")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n32", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n32", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n32", "n07")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n32", "n07")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n32", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n32", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n32", "n07")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n36", "n11"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n36", "n11")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n36", "n11")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n36", "n11")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n36", "n11")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n36", "n11")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n36", "n11")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n36", "n11")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n36", "n11")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n36", "n11")), effect(unconditional), variable(37), value("free-space(rack01, n11)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n36", "n11")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_1", "rack01", "fside", "n25", "n36", "n11")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n18", "n30", "n12"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n18", "n30", "n12")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n18", "n30", "n12")), variable(10), value("empty(rack00)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n18", "n30", "n12")), variable(9), value("free-space(rack00, n30)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n18", "n30", "n12")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n18", "n30", "n12")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n18", "n30", "n12")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n18", "n30", "n12")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n18", "n30", "n12")), effect(unconditional), variable(10), value("empty(rack00)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n18", "n30", "n12")), effect(unconditional), variable(9), value("free-space(rack00, n12)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n18", "n30", "n12")), effect(unconditional), variable(36), value("in(jig0002, rack00)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n18", "n30", "n12")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n25", "n30", "n05"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n25", "n30", "n05")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n25", "n30", "n05")), variable(10), value("empty(rack00)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n25", "n30", "n05")), variable(9), value("free-space(rack00, n30)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n25", "n30", "n05")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n25", "n30", "n05")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n25", "n30", "n05")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n25", "n30", "n05")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n25", "n30", "n05")), effect(unconditional), variable(10), value("empty(rack00)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n25", "n30", "n05")), effect(unconditional), variable(9), value("free-space(rack00, n05)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n25", "n30", "n05")), effect(unconditional), variable(36), value("in(jig0002, rack00)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack00", "fside", "n25", "n30", "n05")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n18", "n00"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n18", "n00")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n18", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n18", "n00")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n18", "n00")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n18", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n18", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n18", "n00")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n18", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n18", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n18", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n18", "n00")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n25", "n07"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n25", "n07")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n25", "n07")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n25", "n07")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n25", "n07")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n25", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n25", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n25", "n07")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n25", "n07")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n25", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n25", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n25", "n07")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n32", "n14"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n32", "n14")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n32", "n14")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n32", "n14")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n32", "n14")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n32", "n14")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n32", "n14")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n32", "n14")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n32", "n14")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n32", "n14")), effect(unconditional), variable(37), value("free-space(rack01, n14)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n32", "n14")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n32", "n14")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n36", "n18"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n36", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n36", "n18")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n36", "n18")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n36", "n18")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n36", "n18")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n36", "n18")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n36", "n18")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n36", "n18")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n36", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n36", "n18")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n18", "n36", "n18")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n25", "n00"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n25", "n00")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n25", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n25", "n00")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n25", "n00")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n25", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n25", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n25", "n00")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n25", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n25", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n25", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n25", "n00")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n32", "n07"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n32", "n07")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n32", "n07")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n32", "n07")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n32", "n07")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n32", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n32", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n32", "n07")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n32", "n07")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n32", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n32", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n32", "n07")), 1).

action(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n36", "n11"))).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n36", "n11")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n36", "n11")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n36", "n11")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n36", "n11")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n36", "n11")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n36", "n11")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n36", "n11")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n36", "n11")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n36", "n11")), effect(unconditional), variable(37), value("free-space(rack01, n11)", true)).
postcondition(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n36", "n11")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
costs(action(("put-down-rack", "jig0002", "factory_trailer_2", "rack01", "fside", "n25", "n36", "n11")), 1).

action(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00"))).
precondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), variable(20), value("in(jig0003, beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
costs(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n32", "n00")), 1).

action(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04"))).
precondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), variable(20), value("in(jig0003, beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
costs(action(("put-down-rack", "jig0003", "beluga_trailer_1", "rack01", "bside", "n32", "n36", "n04")), 1).

action(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00"))).
precondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), variable(20), value("in(jig0003, beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
costs(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n32", "n00")), 1).

action(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04"))).
precondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), variable(20), value("in(jig0003, beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
costs(action(("put-down-rack", "jig0003", "beluga_trailer_2", "rack01", "bside", "n32", "n36", "n04")), 1).

action(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00"))).
precondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), variable(20), value("in(jig0003, factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
costs(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n32", "n00")), 1).

action(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04"))).
precondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), variable(20), value("in(jig0003, factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
costs(action(("put-down-rack", "jig0003", "factory_trailer_1", "rack01", "fside", "n32", "n36", "n04")), 1).

action(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00"))).
precondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), variable(20), value("in(jig0003, factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
costs(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n32", "n00")), 1).

action(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04"))).
precondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), variable(33), value("empty(rack01)", true)).
precondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), variable(20), value("in(jig0003, factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(33), value("empty(rack01)", false)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
costs(action(("put-down-rack", "jig0003", "factory_trailer_2", "rack01", "fside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(17), value("in(jig0001, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(17), value("in(jig0001, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(17), value("in(jig0001, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(17), value("in(jig0001, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(17), value("in(jig0001, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(17), value("in(jig0001, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(17), value("in(jig0001, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(17), value("in(jig0001, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(17), value("in(jig0001, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(17), value("in(jig0001, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(17), value("in(jig0001, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(17), value("in(jig0001, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(17), value("in(jig0001, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(17), value("in(jig0001, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(17), value("in(jig0001, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(17), value("in(jig0001, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(17), value("in(jig0001, rack01)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(37), value("free-space(rack01, n14)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(37), value("free-space(rack01, n11)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(37), value("free-space(rack01, n14)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(37), value("free-space(rack01, n11)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(37), value("free-space(rack01, n14)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(37), value("free-space(rack01, n11)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(37), value("free-space(rack01, n14)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11"))).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(37), value("free-space(rack01, n11)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n25", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(37), value("free-space(rack01, n14)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n32", "n14")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n36", "n18")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n25", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n32", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(37), value("free-space(rack01, n11)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n36", "n11")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n25", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(37), value("free-space(rack01, n14)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n32", "n14")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n36", "n18")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n25", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n32", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(27), value("clear(jig0003, bside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(37), value("free-space(rack01, n11)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n36", "n11")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n25", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(37), value("free-space(rack01, n14)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n32", "n14")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n36", "n18")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n25", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n32", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(37), value("free-space(rack01, n11)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n36", "n11")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n25", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(37), value("free-space(rack01, n14)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n32", "n14")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n36", "n18")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(37), value("free-space(rack01, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n25", "n00")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(37), value("free-space(rack01, n07)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n32", "n07")), 1).

action(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11"))).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(28), value("clear(jig0003, fside)", false)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(37), value("free-space(rack01, n11)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(36), value("in(jig0002, rack01)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n36", "n11")), 1).

action(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(20), value("in(jig0003, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(20), value("in(jig0003, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(20), value("in(jig0003, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(20), value("in(jig0003, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(25), value("clear(jig0001, bside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
costs(action(("stack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(20), value("in(jig0003, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(20), value("in(jig0003, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(20), value("in(jig0003, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(20), value("in(jig0003, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(26), value("clear(jig0001, fside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
costs(action(("stack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(20), value("in(jig0003, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(20), value("in(jig0003, beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), variable(20), value("in(jig0003, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), variable(20), value("in(jig0003, beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(34), value("clear(jig0002, bside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
costs(action(("stack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(20), value("in(jig0003, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(20), value("in(jig0003, factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n36", "n04")), 1).

action(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00"))).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(37), value("free-space(rack01, n32)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), variable(20), value("in(jig0003, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(37), value("free-space(rack01, n00)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n32", "n00")), 1).

action(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04"))).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(37), value("free-space(rack01, n36)", true)).
precondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), variable(20), value("in(jig0003, factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(35), value("clear(jig0002, fside)", false)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(37), value("free-space(rack01, n04)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(20), value("in(jig0003, rack01)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
postcondition(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
costs(action(("stack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n36", "n04")), 1).

action(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_1", "beluga1"))).
precondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_1", "beluga1")), variable(0), value("processed-flight(beluga1)", true)).
precondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_1", "beluga1")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_1", "beluga1")), variable(36), value("in(jig0002, beluga1)", true)).
precondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_1", "beluga1")), variable(39), value("to_unload(jig0002, beluga1)", true)).
postcondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_1", "beluga1")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_1", "beluga1")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_1", "beluga1")), effect(unconditional), variable(39), value("to_unload(dummy-jig, beluga1)", true)).
costs(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_1", "beluga1")), 1).

action(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_2", "beluga1"))).
precondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_2", "beluga1")), variable(0), value("processed-flight(beluga1)", true)).
precondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_2", "beluga1")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_2", "beluga1")), variable(36), value("in(jig0002, beluga1)", true)).
precondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_2", "beluga1")), variable(39), value("to_unload(jig0002, beluga1)", true)).
postcondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_2", "beluga1")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_2", "beluga1")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_2", "beluga1")), effect(unconditional), variable(39), value("to_unload(dummy-jig, beluga1)", true)).
costs(action(("unload-beluga", "jig0002", "dummy-jig", "beluga_trailer_2", "beluga1")), 1).

action(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_1", "beluga3"))).
precondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_1", "beluga3")), variable(0), value("processed-flight(beluga3)", true)).
precondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_1", "beluga3")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_1", "beluga3")), variable(20), value("in(jig0003, beluga3)", true)).
precondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_1", "beluga3")), variable(38), value("to_unload(jig0003, beluga3)", true)).
postcondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_1", "beluga3")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_1", "beluga3")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_1)", true)).
postcondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_1", "beluga3")), effect(unconditional), variable(38), value("to_unload(dummy-jig, beluga3)", true)).
costs(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_1", "beluga3")), 1).

action(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_2", "beluga3"))).
precondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_2", "beluga3")), variable(0), value("processed-flight(beluga3)", true)).
precondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_2", "beluga3")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_2", "beluga3")), variable(20), value("in(jig0003, beluga3)", true)).
precondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_2", "beluga3")), variable(38), value("to_unload(jig0003, beluga3)", true)).
postcondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_2", "beluga3")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_2", "beluga3")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_2)", true)).
postcondition(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_2", "beluga3")), effect(unconditional), variable(38), value("to_unload(dummy-jig, beluga3)", true)).
costs(action(("unload-beluga", "jig0003", "dummy-jig", "beluga_trailer_2", "beluga3")), 1).

action(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(17), value("in(jig0001, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(17), value("in(jig0001, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(17), value("in(jig0001, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(17), value("in(jig0001, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(17), value("in(jig0001, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(17), value("in(jig0001, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(17), value("in(jig0001, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(25), value("clear(jig0001, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(17), value("in(jig0001, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(26), value("clear(jig0001, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(17), value("in(jig0001, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0001", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(37), value("free-space(rack01, n14)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(37), value("free-space(rack01, n11)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(37), value("free-space(rack01, n14)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(37), value("free-space(rack01, n11)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(18), value("next-to(jig0001, jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(19), value("next-to(jig0002, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(18), value("next-to(jig0001, jig0002, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(19), value("next-to(jig0002, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(37), value("free-space(rack01, n14)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(37), value("free-space(rack01, n11)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(37), value("free-space(rack01, n14)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(37), value("free-space(rack01, n11)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(15), value("next-to(jig0001, jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(16), value("next-to(jig0002, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(15), value("next-to(jig0001, jig0002, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(16), value("next-to(jig0002, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n00", "n18")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n07", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(37), value("free-space(rack01, n14)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n14", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n18", "n18", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n00", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n07", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(37), value("free-space(rack01, n11)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_1", "rack01", "bside", "fside", "n25", "n11", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n00", "n18")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n07", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(37), value("free-space(rack01, n14)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n14", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n18", "n18", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n00", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n07", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(34), value("clear(jig0002, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(37), value("free-space(rack01, n11)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(27), value("clear(jig0003, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(36), value("in(jig0002, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "beluga_trailer_2", "rack01", "bside", "fside", "n25", "n11", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n00", "n18")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n07", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(37), value("free-space(rack01, n14)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n14", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n18", "n18", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n00", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n07", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(37), value("free-space(rack01, n11)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_1", "rack01", "fside", "bside", "n25", "n11", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(37), value("free-space(rack01, n18)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n00", "n18")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n07", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(37), value("free-space(rack01, n14)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n14", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(4), value("size(jig0002, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(37), value("free-space(rack01, n18)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n18", "n18", "n36")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(37), value("free-space(rack01, n25)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n00", "n25")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(37), value("free-space(rack01, n07)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n07", "n32")), 1).

action(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36"))).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(35), value("clear(jig0002, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(4), value("size(jig0002, n25)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(37), value("free-space(rack01, n11)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(28), value("clear(jig0003, fside)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(36), value("in(jig0002, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0002", "jig0003", "factory_trailer_2", "rack01", "fside", "bside", "n25", "n11", "n36")), 1).

action(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(13), value("next-to(jig0001, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(14), value("next-to(jig0003, jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(25), value("clear(jig0001, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(13), value("next-to(jig0001, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(14), value("next-to(jig0003, jig0001, bside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0001", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(20), value("in(jig0003, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(20), value("in(jig0003, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(20), value("in(jig0003, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(17), value("in(jig0001, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(11), value("next-to(jig0001, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(12), value("next-to(jig0003, jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(26), value("clear(jig0001, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(20), value("in(jig0003, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(11), value("next-to(jig0001, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(12), value("next-to(jig0003, jig0001, fside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0001", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(29), value("empty(beluga_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(29), value("empty(beluga_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_1", "rack01", "bside", "fside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(27), value("clear(jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(30), value("empty(beluga_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(23), value("next-to(jig0002, jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), variable(24), value("next-to(jig0003, jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(34), value("clear(jig0002, bside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(30), value("empty(beluga_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(20), value("in(jig0003, beluga_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(23), value("next-to(jig0002, jig0003, fside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), effect(unconditional), variable(24), value("next-to(jig0003, jig0002, bside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0002", "beluga_trailer_2", "rack01", "bside", "fside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(20), value("in(jig0003, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(31), value("empty(factory_trailer_1)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(31), value("empty(factory_trailer_1)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(20), value("in(jig0003, factory_trailer_1)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_1", "rack01", "fside", "bside", "n32", "n04", "n36")), 1).

action(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32"))).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(37), value("free-space(rack01, n00)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(37), value("free-space(rack01, n32)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(20), value("in(jig0003, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n00", "n32")), 1).

action(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36"))).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(28), value("clear(jig0003, fside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(36), value("in(jig0002, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(32), value("empty(factory_trailer_2)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(37), value("free-space(rack01, n04)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(20), value("in(jig0003, rack01)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(21), value("next-to(jig0002, jig0003, bside)", true)).
precondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), variable(22), value("next-to(jig0003, jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(35), value("clear(jig0002, fside)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(32), value("empty(factory_trailer_2)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(37), value("free-space(rack01, n36)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(20), value("in(jig0003, factory_trailer_2)", true)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(21), value("next-to(jig0002, jig0003, bside)", false)).
postcondition(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), effect(unconditional), variable(22), value("next-to(jig0003, jig0002, fside)", false)).
costs(action(("unstack-rack", "jig0003", "jig0002", "factory_trailer_2", "rack01", "fside", "bside", "n32", "n04", "n36")), 1).

% initial state
initialState(variable(0), value("processed-flight(beluga1)", true)).
initialState(variable(1), value("to_load(typed, slot0, beluga3)", true)).
initialState(variable(2), value("to_load(typee, slot0, beluga2)", true)).
initialState(variable(3), value("to_deliver(jig0001, pl1)", true)).
initialState(variable(4), value("size(jig0002, n25)", true)).
initialState(variable(5), value("empty(hangar1)", true)).
initialState(variable(6), value("empty(hangar2)", true)).
initialState(variable(7), value("to_deliver(jig0002, pl2)", true)).
initialState(variable(8), value("empty(hangar3)", true)).
initialState(variable(9), value("free-space(rack00, n30)", true)).
initialState(variable(10), value("empty(rack00)", true)).
initialState(variable(11), value("next-to(jig0001, jig0003, bside)", false)).
initialState(variable(12), value("next-to(jig0003, jig0001, fside)", false)).
initialState(variable(13), value("next-to(jig0001, jig0003, fside)", false)).
initialState(variable(14), value("next-to(jig0003, jig0001, bside)", false)).
initialState(variable(15), value("next-to(jig0001, jig0002, bside)", false)).
initialState(variable(16), value("next-to(jig0002, jig0001, fside)", false)).
initialState(variable(17), value("in(jig0001, rack01)", true)).
initialState(variable(18), value("next-to(jig0001, jig0002, fside)", false)).
initialState(variable(19), value("next-to(jig0002, jig0001, bside)", false)).
initialState(variable(20), value("in(jig0003, beluga3)", true)).
initialState(variable(21), value("next-to(jig0002, jig0003, bside)", false)).
initialState(variable(22), value("next-to(jig0003, jig0002, fside)", false)).
initialState(variable(23), value("next-to(jig0002, jig0003, fside)", false)).
initialState(variable(24), value("next-to(jig0003, jig0002, bside)", false)).
initialState(variable(25), value("clear(jig0001, bside)", true)).
initialState(variable(26), value("clear(jig0001, fside)", true)).
initialState(variable(27), value("clear(jig0003, bside)", false)).
initialState(variable(28), value("clear(jig0003, fside)", false)).
initialState(variable(29), value("empty(beluga_trailer_1)", true)).
initialState(variable(30), value("empty(beluga_trailer_2)", true)).
initialState(variable(31), value("empty(factory_trailer_1)", true)).
initialState(variable(32), value("empty(factory_trailer_2)", true)).
initialState(variable(33), value("empty(rack01)", false)).
initialState(variable(34), value("clear(jig0002, bside)", false)).
initialState(variable(35), value("clear(jig0002, fside)", false)).
initialState(variable(36), value("in(jig0002, beluga1)", true)).
initialState(variable(37), value("free-space(rack01, n04)", true)).
initialState(variable(38), value("to_unload(jig0003, beluga3)", true)).
initialState(variable(39), value("to_unload(jig0002, beluga1)", true)).
initialState(variable(40), value("to_load(dummy-type, dummy-slot, beluga2)", false)).
initialState(variable(41), value("empty(jig0001)", false)).
initialState(variable(42), value("empty(jig0002)", false)).
initialState(variable(43), value("to_load(dummy-type, dummy-slot, beluga3)", false)).

% goal
goal(variable(38), value("to_unload(dummy-jig, beluga3)", true)).
goal(variable(39), value("to_unload(dummy-jig, beluga1)", true)).
goal(variable(40), value("to_load(dummy-type, dummy-slot, beluga2)", true)).
goal(variable(41), value("empty(jig0001)", true)).
goal(variable(42), value("empty(jig0002)", true)).
goal(variable(43), value("to_load(dummy-type, dummy-slot, beluga3)", true)).
