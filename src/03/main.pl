:- use_module("../aocutils.pl").
:- use_module(library(readutil)).
:- initialization(main, main).

main :-
    current_prolog_flag(argv, [File]),
    read_file_to_string(File, Input, []),
    part1(Input, Part1Result),
    part2(Part2Result),
    writeln(Part1Result),
    writeln(Part2Result).

part1(Input, Result) :-
    split_string(Input, "\n", "\n", InputLines),
    maplist(string_chars, InputLines, Grid),
    findall((X,Y), (
        nth0(X, Grid, Row),
        nth0(Y, Row, '#')
    ), TreeLocs),
    maplist(assert_tree, TreeLocs),
    findall((X1,Y1,D), (
        is_tree((X1, Y1)),
        is_tree((X1, Y2)),
        is_tree((X2, Y1)),
        D is Y2 - Y1,
        D is X2 - X1,
        D > 0,
        is_tree((X2, Y2))
    ), SquareCorners),
    length(SquareCorners, NumSquareCorners),
    Result = NumSquareCorners.

part2(Result) :-
    findall((X1,Y1,DX,DY), (
        is_tree((X1, Y1)),
        is_tree((X2, Y2)),
        DX is X2 - X1,
        DY is Y2 - Y1,
        Y3 is Y2 + DX,
        X3 is X2 - DY,
        X4 is X3 - DX,
        Y4 is Y3 - DY,
        is_tree((X3, Y3)),
        is_tree((X4, Y4)),
        DX >= 0,
        DY >= 0,
        (DX > 0 ; DY > 0)
    ), SquareCorners),
    length(SquareCorners, NumSquareCorners),
    Result is NumSquareCorners / 2.

% making global facts is probably not a good idea...
% should look into proper data structures in prolog
assert_tree(Pos) :- assertz(is_tree(Pos)).
