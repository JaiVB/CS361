:- use_module(library(plunit)).
:- consult('../2_logic_programs.pl').

:- begin_tests(propositional).

test(fact_e) :- e.
test(fact_f) :- f.
test(fact_b) :- b.
test(derive_a) :- a.
test(derive_c) :- c.

:- end_tests(propositional).

:- begin_tests(royal_family).

test(parent_fact) :- p(victoria, edward7).
test(victoria_grandparent_of_george5) :- g(victoria, george5).
test(george5_grandparent_of_elizabeth2) :- g(george5, elizabeth2).
test(edward7_grandparent_of_george6) :- g(edward7, george6).
test(alexandra_grandparent_of_george6) :- g(alexandra, george6).
test(victoria_not_grandparent_of_george6, [fail]) :- g(victoria, george6).
test(grandchildren_of_victoria, all(X == [george5])) :- g(victoria, X).
test(grandparents_of_george6, all(X == [edward7, alexandra])) :- g(X, george6).
test(all_grandparent_pairs, all(X-Y == [edward7-george6, victoria-george5, alexandra-george6, george5-elizabeth2])) :- g(X, Y).
test(parent_is_not_grandparent, [fail]) :- g(edward7, george5).

:- end_tests(royal_family).
