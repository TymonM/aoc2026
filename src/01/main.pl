:- use_module("../aocutils.pl").
:- use_module(library(readutil)).
:- initialization(main, main).

main :-
    current_prolog_flag(argv, [File]),
    read_file_to_string(File, Input, []),
    part1(Input, Part1Result),
    part2(Input, Part2Result),
    writeln(Part1Result),
    writeln(Part2Result).

part1(Input, Result) :-
    split_string(Input, "\n", "\n", InputSplit),
    maplist(number_string, Nums, InputSplit),
    zero_list(Counts, 1000),
    CountsArray =.. [array|Counts],
    forall(member(Num, Nums), (
        arg(Num, CountsArray, OldCount),
        NewCount is OldCount+1,
        nb_setarg(Num, CountsArray, NewCount)
    )),
    CountsArray =.. [array|CountsList],
    findall(Count-Value, (
        between(1, 1000, Value),
        arg(Value, CountsArray, Count)
    ), MappedCounts),

    sort(1, @>=, MappedCounts, SortedCounts),
    maplist(dropCount, SortedCounts, SortedValues),
    productFirst(SortedValues, 3, Result).

part2(Input, Result) :-
    split_string(Input, "\n", "\n", InputSplit),
    maplist(number_string, Nums, InputSplit),
    zero_list(Counts, 1000),
    CountsArray =.. [array|Counts],
    forall(member(Num, Nums), (
        arg(Num, CountsArray, OldCount),
        NewCount is OldCount+1,
        nb_setarg(Num, CountsArray, NewCount)
    )),
    CountsArray =.. [array|CountsList],
    findall(Count-Value, (
        between(1, 1000, Value),
        arg(Value, CountsArray, Count)
    ), MappedCounts),
    withoutZeros(MappedCounts, FilteredCounts),

    keysort(FilteredCounts, SortedCounts),
    maplist(dropCount, SortedCounts, SortedValues),
    productFirst(SortedValues, 3, Result).

dropCount(A-B,B).

productFirst(A, 0, 1) :- !.
productFirst([X|Rest], Length, Result) :-
    Length > 0,
    RestLength is Length-1,
    productFirst(Rest, RestLength, RestResult),
    Result is X*RestResult.

withoutZeros([], []) :- !.
withoutZeros([0-_|Rest], Result) :-
    withoutZeros(Rest, Result), !.
withoutZeros([X|Rest],[X|Result]) :-
    withoutZeros(Rest, Result).