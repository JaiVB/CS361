member(X,[X|_]).
member(X,[_|Y]) :- member(X,Y).

append([],X,X).
append([H|T],Y,[H|Z]) :- append(T,Y,Z).
