parent(kim, holly).
parent(margaret, kim).
parent(margaret, kent).
parent(esther, margaret).
parent(herbert, margaret).
parent(herbert, jean).
greatgrandparent(GGP, GGC) :-
  parent(GGP, GP), parent(GP, P), parent(P, GGC).

female(esther).
female(margaret).
female(jean).
female(kim).
female(holly).
male(herbert).
male(kent).


mother(X,Y) :- parent(X, Y), female(X).

father(X,Y):- parent(X, Y), not(female(X)).

sister(X,Y):- parent(P, X), parent(P, Y), female(X), not(X = Y).

grandson(GS, GP) :- parent(P, GS), parent(GP, P), male(GS).



oddSize(X) :- length(X, N), 0 is N mod 2.



rangelist(_, []).
rangelist(N, [_|T]) :- N > 0, N1 is N - 1, rangelist(N1, T).

isMember(X, [X| _]).
isMember(X, [_|T]) :- isMember(X,T).

submulset([], _).
submulset([H|T], L) :- member(H, L), submulset(T, L).


edge(start, a).
edge(start, d).
edge(a, b).
edge(b, c).
edge(a, c).
edge(b, d).
edge(b, e).
edge(d, e).
edge(e, a).
edge(c, end).
edge(e, end).

path([]).
path([_]).
path([A, B | T]) :- edge(A, B), path([B | T]).


last([X], X).
last([_ | T], X) :- last(T, X).


cycle(L) :- L = [First|_], path(L), last(L, Last), edge(Last, First).
