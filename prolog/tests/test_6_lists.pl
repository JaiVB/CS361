:- use_module(library(plunit)).
:- consult('../6_lists.pl').

:- begin_tests(member).

test(first_element, [nondet]) :- member(a,[a,b,c]).
test(last_element, [nondet]) :- member(c,[a,b,c]).
test(not_a_member, [fail]) :- member(d,[a,b,c]).
test(empty_list, [fail]) :- member(_,[]).
test(enumerate, all(X == [a,b,c])) :- member(X,[a,b,c]).
test(duplicates_found_twice, all(X == [1,1])) :- member(X,[1,2,1]), X == 1.

:- end_tests(member).

:- begin_tests(append).

test(slide_example, true(L == [english,russian,spanish])) :-
    append([english,russian],[spanish],L).
test(empty_left, true(L == [1,2])) :- append([],[1,2],L).
test(empty_right, true(L == [1,2])) :- append([1,2],[],L).
test(find_prefix, [true(X == [1,2]), nondet]) :- append(X,[3],[1,2,3]).
test(all_splits, all(X-Y == [[]-[a,b], [a]-[b], [a,b]-[]])) :- append(X,Y,[a,b]).

:- end_tests(append).

:- begin_tests(list_notation).

test(head_tail, true(H-T == 1-[2,3])) :- [H|T] = [1,2,3].
test(two_elements, true(X-Y == a-b)) :- [X,Y] = [a,b].
test(third_element, true(Y == c)) :- [_,_,Y] = [a,b,c].

:- end_tests(list_notation).
