:- use_module(library(plunit)).
:- consult('../4_speaks.pl').

:- begin_tests(speaks).

test(allen_russian) :- speaks(allen,russian).
test(languages_mary_speaks, all(L == [russian, english])) :- speaks(mary,L).
test(russian_speakers, all(P == [allen, mary])) :- speaks(P,russian).

:- end_tests(speaks).

:- begin_tests(talkswith).

test(bob_allen_goal_without_variables, [fail]) :- talkswith(bob,allen).
test(allen_mary, [nondet]) :- talkswith(allen,mary).
test(bob_mary, [nondet]) :- talkswith(bob,mary).
test(who_talks_with_allen, all(Who == [mary])) :- talkswith(Who,allen).
test(who_talks_with_mary, all(Who == [allen, bob])) :- talkswith(Who,mary).
test(nobody_talks_with_self, [fail]) :- talkswith(X,X).
test(all_pairs, all(A-B == [allen-mary, bob-mary, mary-allen, mary-bob])) :- talkswith(A,B).

:- end_tests(talkswith).
