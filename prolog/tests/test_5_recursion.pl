:- use_module(library(plunit)).
:- consult('../5_recursion.pl').

:- begin_tests(factorial).

test(factorial_0, [true(X == 1), nondet]) :- factorial(0,X).
test(factorial_1, [true(X == 1), nondet]) :- factorial(1,X).
test(factorial_4, [true(X == 24), nondet]) :- factorial(4,X).
test(factorial_5, [true(X == 120), nondet]) :- factorial(5,X).
test(factorial_10, [true(X == 3628800), nondet]) :- factorial(10,X).
test(factorial_25_big_int, [true(X == 15511210043330985984000000), nondet]) :- factorial(25,X).
test(factorial_check, [nondet]) :- factorial(6,720).
test(factorial_negative_fails, [fail]) :- factorial(-1,_).

:- end_tests(factorial).

:- begin_tests(fib).

test(fib_0, [true(X == 1), nondet]) :- fib(0,X).
test(fib_1, [true(X == 1), nondet]) :- fib(1,X).
test(fib_2, [true(X == 2), nondet]) :- fib(2,X).
test(fib_5, [true(X == 8), nondet]) :- fib(5,X).
test(fib_10, [true(X == 89), nondet]) :- fib(10,X).
test(fib_first_ten, true(L == [1,1,2,3,5,8,13,21,34,55])) :-
    findall(F, (between(0,9,N), once(fib(N,F))), L).
test(fib_negative_fails, [fail]) :- fib(-1,_).

:- end_tests(fib).
