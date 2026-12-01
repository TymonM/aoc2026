:- module(aocutils, [
    zero_list/2
]).

zero_list([], 0) :- !.
zero_list([0|Rest], Length) :-
    RestLength is Length-1,
    zero_list(Rest, RestLength).