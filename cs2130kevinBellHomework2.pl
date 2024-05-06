% Kevin Bell
% Homework 2
% File: cs2130kevinBellHomework2.pl
% This is another practice Prolog program that creates a family tree


% Facts for females
female(ann).
female(beth).
female(liz).
female(sue).
female(jill).
female(mary).
female(carol).

% Facts for males
male(bob).
male(ted).
male(bill).
male(sam).
male(harry).
male(john).
male(matt).

% parentof facts based on the family tree diagram
parentof(beth,bill).
parentof(bill,jill).
parentof(bill,liz).
parentof(ann,jill).
parentof(ann,liz).
parentof(ann,ted).
parentof(liz,matt).
parentof(matt,john).
parentof(bob,carol).
parentof(harry,sue).
parentof(harry,sam).
parentof(carol,sue).
parentof(carol,sam).
parentof(sue,mary).
parentof(mary,john).

% Rule for childof
childof(Child, Parent) :- parentof(Parent, Child).

% Rule for siblings
siblings(Sib1, Sib2) :- parentof(Parent, Sib1), parentof(Parent, Sib2), Sib1 \== Sib2.

% Rule for sisterof
sisterof(Sis, Sib) :- siblings(Sis, Sib), female(Sis).

% Rule for ancestor_of
ancestor_of(A,B) :- parentof(A,B).
ancestor_of(A,B) :- parentof(A,C), ancestor_of(C,B).

% Rule for ancestor_gen
ancestor_gen(A,B,G) :- parentof(A,B), G is 1.
ancestor_gen(A,B,G) :- parentof(A,C), ancestor_gen(C,B,F), G is F + 1.

% Facts for mygate
mygate(0,0,0,1).
mygate(0,0,1,1).
mygate(0,1,0,0).
mygate(0,1,1,0).
mygate(1,0,0,1).
mygate(1,0,1,0).
mygate(1,1,0,1).
mygate(1,1,1,1).

% Facts for myxor
myxor(0,0,0).
myxor(0,1,1).
myxor(1,0,1).
myxor(1,1,0).

% Facts for mynand
mynand(0,0,1).
mynand(0,1,1).
mynand(1,0,1).
mynand(1,1,0).

% Rule for mycircuit
mycircuit(X,Y,Z,F) :- myxor(X,Y,T1), myxor(T1,Z,T2), mynand(T1,T2,F), write(X),write(' '),write(Y),write(' '),write(Z),write(' '),write(F),write('\n').
