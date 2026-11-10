#const n=10.
1 { q(X,1..n) } 1 :- X=1..n.
:- q(X,Y), q(X',Y), X<X'.
:- q(X,Y), q(X',Y'), X<X', X'-X = Y'-Y.
:- q(X,Y), q(X',Y'), X<X', X'-X = Y-Y'.
