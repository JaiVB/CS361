:- use_module(library(plunit)).

:- begin_tests(arithmetic).

test(is_assignment, true(X == 9)) :- X is 4+5.
test(sin, true(X =:= 1.0)) :- X is sin(pi/2).
test(mod, true(X == 1)) :- X is 7 mod 3.
test(abs, true(X == 5)) :- X is abs(-5).
test(min_max, true(A-B == 2-9)) :- A is min(2,9), B is max(2,9).
test(sqrt, true(X =:= 3.0)) :- X is sqrt(9).
test(power, true(X =:= 8)) :- X is 2^3.

:- end_tests(arithmetic).

:- begin_tests(comparisons).

test(arith_equal) :- 2+2 =:= 4.
test(arith_not_equal) :- 2+2 =\= 5.
test(not_identical) :- a \== b.
test(greater) :- 5 > 3.
test(less) :- 3 < 5.
test(greater_equal) :- 5 >= 5.
test(less_equal) :- 4 =< 5.

:- end_tests(comparisons).

:- begin_tests(type_checks).

test(var) :- var(_).
test(nonvar) :- nonvar(a).
test(integer) :- integer(3).
test(float) :- float(2.5).
test(number) :- number(5).
test(atom) :- atom(hello).
test(string) :- string("Hello").
test(not_integer, [fail]) :- integer(2.5).

:- end_tests(type_checks).

:- begin_tests(builtin_list_predicates).

test(length, true(N == 3)) :- length([a,b,c],N).
test(reverse, true(R == [3,2,1])) :- reverse([1,2,3],R).
test(sort_removes_duplicates, true(S == [1,2,3])) :- sort([3,1,2,3,1],S).

:- end_tests(builtin_list_predicates).

% The rest of the functions named on the "Prolog language" slide.
:- begin_tests(remaining_functions).

test(add_sub_mul, true(X == 11)) :- X is 3 + 4 * 2 - 0.
test(subtract, true(X == -2)) :- X is 3 - 5.
test(multiply, true(X == 42)) :- X is 6 * 7.
test(divide, true(X =:= 3.5)) :- X is 7 / 2.
test(sign, true(A-B-C == -1-0-1)) :- A is sign(-9), B is sign(0), C is sign(9).
test(random_in_range) :-
    forall(between(1,200,_), (X is random(10), integer(X), X >= 0, X < 10)).
test(cos, true(abs(X - 1.0) < 1.0e-9)) :- X is cos(0).
test(tan, true(abs(X - 1.0) < 1.0e-9)) :- X is tan(pi/4).
test(log, true(abs(X - 1.0) < 1.0e-9)) :- X is log(e).
test(exp, true(abs(X - e) < 1.0e-9)) :- X is exp(1).
test(builtin_append, true(L == [1,2,3])) :- lists:append([1,2],[3],L).
test(builtin_member, all(X == [a,b])) :- lists:member(X,[a,b]).

:- end_tests(remaining_functions).
