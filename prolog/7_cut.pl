f(0,1) :- !.
f(_,5).   % see tests: f(0,5) also succeeds, because f(0,1) does not match it

bsort(L,S) :- append(U,[A,B|V],L), B<A, !, append(U,[B,A|V],M), bsort(M,S).
bsort(L,L).
