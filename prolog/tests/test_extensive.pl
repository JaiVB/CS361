% Checks each program against an independent definition over many inputs.
:- use_module(library(plunit)).
:- use_module(library(lists)).
:- consult('../5_recursion.pl').
:- consult('../7_cut.pl').
:- f3:consult('../3_explicit_definitions.pl').   % own module: 7_cut.pl also defines f/2
:- consult('../4_speaks.pl').

% A list of length 0..6 over a small alphabet, so duplicates are common.
small_list(L) :- between(0,6,N), length(L,N), maplist([X]>>between(1,4,X), L).

:- begin_tests(extensive).

test(bsort_matches_msort_on_every_list_up_to_6) :-
    forall(small_list(L), (findall(S, bsort(L,S), Answers), msort(L,E), Answers == [E])).

test(factorial_recurrence_to_200, [nondet]) :-
    forall(between(1,200,N),
           ( M is N-1, once(factorial(N,A)), once(factorial(M,B)), A =:= N*B )).

test(fib_recurrence_to_18) :-
    forall(between(2,18,N),
           ( A is N-1, B is N-2,
             once(fib(N,R)), once(fib(A,R1)), once(fib(B,R2)), R =:= R1+R2 )).

test(g_doubles, [nondet]) :-
    forall(between(-500,500,X), (f3:g(X,Y), Y =:= X+X)).

test(f_is_1_at_0_and_5_above) :-
    once(f3:f(0,1)),
    forall(between(1,500,X), (f3:f(X,Y), Y == 5)).

test(talkswith_is_symmetric) :-
    forall(talkswith(A,B), talkswith(B,A)).

test(talkswith_means_shared_language_and_different_people) :-
    People = [allen,bob,mary],
    forall((member(A,People), member(B,People)),
           (   ( A \== B, speaks(A,L), speaks(B,L) )
           ->  once(talkswith(A,B))
           ;   \+ talkswith(A,B) )).

:- end_tests(extensive).
