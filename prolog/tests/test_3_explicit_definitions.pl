:- use_module(library(plunit)).
:- consult('../3_explicit_definitions.pl').

:- begin_tests(f_explicit).

test(f_of_0, [true(Y == 1), nondet]) :- f(0,Y).
test(f_of_1, true(Y == 5)) :- f(1,Y).
test(f_of_100, true(Y == 5)) :- f(100,Y).
test(f_of_0_only_answer, all(Y == [1])) :- f(0,Y).
test(f_negative_fails, [fail]) :- f(-3,_).

:- end_tests(f_explicit).

:- begin_tests(g_explicit).

test(g_of_0, true(Y == 0)) :- g(0,Y).
test(g_of_4, true(Y == 8)) :- g(4,Y).
test(g_of_negative, true(Y == -6)) :- g(-3,Y).
test(g_of_real, true(Y =:= 5.0)) :- g(2.5,Y).
test(g_check_answer) :- g(7,14).
test(g_wrong_answer, [fail]) :- g(7,15).

:- end_tests(g_explicit).
