:- module(aocutils, [
    repeat/3,
    replace/4
]).

repeat(_, 0, []).
repeat(El, N, [El|Rest]) :-
    N > 0,
    RestLen is N-1,
    repeat(El, RestLen, Rest).

replace([], _, _, []).
replace([El1|Rest], El1, El2, [El2|RestOut]) :- !, replace(Rest, El1, El2, RestOut).
replace([X|Rest], El1, El2, [X|RestOut]) :- replace(Rest, El1, El2, RestOut).