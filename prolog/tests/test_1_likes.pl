:- use_module(library(plunit)).
:- consult('../1_likes.pl').

:- begin_tests(likes).

test(john_likes_mary) :- likes(john,mary).
test(mary_likes_sue) :- likes(mary,sue).
test(mary_likes_tom) :- likes(mary,tom).
test(john_does_not_like_sue, [fail]) :- likes(john,sue).
test(who_mary_likes, all(X == [sue,tom])) :- likes(mary,X).
test(who_likes_mary, all(X == [john])) :- likes(X,mary).
test(all_pairs, all(X-Y == [john-mary, mary-sue, mary-tom])) :- likes(X,Y).
test(unknown_person, [fail]) :- likes(bob,_).

:- end_tests(likes).
