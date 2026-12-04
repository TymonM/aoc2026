:- module(aocutils, [
    repeat/3
]).

repeat(_, 0, []).
repeat(El, N, [El|Rest]) :-
    N > 0,
    RestLen is N-1,
    repeat(El, RestLen, Rest).