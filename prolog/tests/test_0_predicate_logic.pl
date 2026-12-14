:- use_module(library(plunit)).
:- consult('../0_predicate_logic.pl').

:- begin_tests(syllogism).
test(socrates_is_mortal) :- mortal(socrates).
test(who_is_mortal, all(X == [socrates])) :- mortal(X).
test(unknown_is_not_mortal, [fail]) :- mortal(zeus).
:- end_tests(syllogism).

:- begin_tests(resolution).
test(no_grandchild_yet, [fail]) :- g(john,_).
% Add any p(jim,z) fact and g(john,z) must follow, as the resolvent says.
test(resolvent, [setup(assertz(user:p(jim,ann))), cleanup(retract(user:p(jim,ann))),
                 all(Z == [ann])]) :- g(john,Z).
:- end_tests(resolution).

% Unification slides: substitutions and the algorithm's rules.
:- begin_tests(unification).
test(brotherof, true(X-Y == bill-john)) :- brotherof(john,X) = brotherof(Y,bill).
test(identity) :- b = b.
test(decompose, true(X-Y == 1-2)) :- f(X,2) = f(1,Y).
test(conflict, [fail]) :- f(a) = g(a).
test(arity_conflict, [fail]) :- f(a) = f(a,b).
test(occurs_check, [fail]) :- unify_with_occurs_check(X, f(X)).
:- end_tests(unification).
