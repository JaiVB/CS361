% Predicate logic examples from the first part of the slides, written in Prolog.

% Aristotle's syllogism / modus ponens with variables:
%   man(x) -> mortal(x),  man(socrates)  |-  mortal(socrates)
man(socrates).
mortal(X) :- man(X).

% Resolution example: p(john,jim) with  ~p(x,y) v ~p(y,z) v g(x,z).
% Resolving on p(x,y) gives  ~p(jim,z) v g(john,z),  i.e. g(john,Z) :- p(jim,Z).
% (The slide prints bob in place of jim, which does not follow.)
:- dynamic p/2.
p(john,jim).
g(X,Z) :- p(X,Y), p(Y,Z).
