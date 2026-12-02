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
    string_chars(Input, Chars),
    robot(Chars, 1, Result).

part2(Input, Result) :-
    string_chars(Input, Chars),
    maplist(sortmp, Chars, SortReadyChars),
    msort(SortReadyChars, SortedChars),
    maplist(sortmp, Program, SortedChars),
    robot(Program, 1, Result).

robot([], Position, Result) :-
    !,
    Result is Position - 1.
robot([X|Rest], Position, Result) :-
    Mod is Position mod 6,
    NewPosition is Position + 1,
    (
        mp(X, Mod),
        robot(Rest, NewPosition, Result)
    ;   robot([X|Rest], NewPosition, Result)
    ).

mp('r', 0).
mp('o', 1).
mp('y', 2).
mp('g', 3).
mp('b', 4).
mp('v', 5).

sortmp('r', 0).
sortmp('v', 1).
sortmp('b', 2).
sortmp('g', 3).
sortmp('y', 4).
sortmp('o', 5).
