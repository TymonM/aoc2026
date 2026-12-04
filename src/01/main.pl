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
    repeat(0, 1000, Counts),
    CountsArray =.. [array|Counts],
    forall(member(Num, Nums), (
        arg(Num, CountsArray, OldCount),
        NewCount is OldCount+1,
        nb_setarg(Num, CountsArray, NewCount)
    )),
    findall(Count-Value, (
        between(1, 1000, Value),
        arg(Value, CountsArray, Count)
    ), MappedCounts),

    sort(1, @>=, MappedCounts, SortedCounts),
    maplist(drop_count, SortedCounts, SortedValues),
    product_first(SortedValues, 3, Result).

part2(Input, Result) :-
    split_string(Input, "\n", "\n", InputSplit),
    maplist(number_string, Nums, InputSplit),
    repeat(0, 1000, Counts),
    CountsArray =.. [array|Counts],
    forall(member(Num, Nums), (
        arg(Num, CountsArray, OldCount),
        NewCount is OldCount+1,
        nb_setarg(Num, CountsArray, NewCount)
    )),
    findall(Count-Value, (
        between(1, 1000, Value),
        arg(Value, CountsArray, Count)
    ), MappedCounts),
    without_zeros(MappedCounts, FilteredCounts),

    keysort(FilteredCounts, SortedCounts),
    maplist(drop_count, SortedCounts, SortedValues),
    product_first(SortedValues, 3, Result).

drop_count(A-B,B).

product_first(A, 0, 1) :- !.
product_first([X|Rest], Length, Result) :-
    Length > 0,
    RestLength is Length-1,
    product_first(Rest, RestLength, RestResult),
    Result is X*RestResult.

without_zeros([], []) :- !.
without_zeros([0-_|Rest], Result) :- !,
    without_zeros(Rest, Result).
without_zeros([X|Rest],[X|Result]) :-
    without_zeros(Rest, Result).