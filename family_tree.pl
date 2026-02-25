% ============================================================
% Family Tree Program in Prolog
% Assignment 8: Building a Family Tree
% ============================================================

% ------------------------------------------------------------
% FACTS: Gender definitions
% ------------------------------------------------------------
male(john).
male(james).
male(robert).
male(william).
male(david).
male(michael).
male(daniel).

female(mary).
female(susan).
female(linda).
female(lisa).
female(emma).
female(sarah).
female(karen).

% ------------------------------------------------------------
% FACTS: Parent relationships — parent(Parent, Child)
% ------------------------------------------------------------

% Generation 1: John and Mary are grandparents
parent(john, james).
parent(john, susan).
parent(mary, james).
parent(mary, susan).

% Generation 2: James and Linda's children
parent(james, william).
parent(james, lisa).
parent(linda, william).
parent(linda, lisa).

% Generation 2: Susan and Robert's children
parent(susan, david).
parent(susan, emma).
parent(robert, david).
parent(robert, emma).

% Generation 3: William and Sarah's child
parent(william, michael).
parent(sarah, michael).

% Generation 3: David and Karen's child
parent(david, daniel).
parent(karen, daniel).

% ------------------------------------------------------------
% RULES: Derived relationships
% ------------------------------------------------------------

% Father: X is the father of Y if X is male and X is a parent of Y.
father(X, Y) :-
    male(X),
    parent(X, Y).

% Mother: X is the mother of Y if X is female and X is a parent of Y.
mother(X, Y) :-
    female(X),
    parent(X, Y).

% Child: X is a child of Y if Y is a parent of X.
child(X, Y) :-
    parent(Y, X).

% Sibling: X and Y are siblings if they share at least one parent
% and are not the same person.
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

% Grandparent: X is the grandparent of Y if X is the parent of Z
% and Z is the parent of Y.
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% Grandmother and Grandfather
grandmother(X, Y) :-
    female(X),
    grandparent(X, Y).

grandfather(X, Y) :-
    male(X),
    grandparent(X, Y).

% Uncle: X is an uncle of Y if X is male and X is a sibling of
% one of Y's parents.
uncle(X, Y) :-
    male(X),
    sibling(X, Z),
    parent(Z, Y).

% Aunt: X is an aunt of Y if X is female and X is a sibling of
% one of Y's parents.
aunt(X, Y) :-
    female(X),
    sibling(X, Z),
    parent(Z, Y).

% Cousin: X and Y are cousins if their respective parents are siblings.
cousin(X, Y) :-
    parent(A, X),
    parent(B, Y),
    sibling(A, B),
    X \= Y.

% ------------------------------------------------------------
% RECURSIVE RULES: Ancestor and Descendant
% ------------------------------------------------------------

% Ancestor — Base case: X is an ancestor of Y if X is a parent of Y.
ancestor(X, Y) :-
    parent(X, Y).

% Ancestor — Recursive case: X is an ancestor of Y if X is a parent of Z
% and Z is an ancestor of Y.
ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

% Descendant: X is a descendant of Y if Y is an ancestor of X.
descendant(X, Y) :-
    ancestor(Y, X).