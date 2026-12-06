:- use_module("../aocutils.pl").
:- use_module(library(readutil)).
:- initialization(main, main).

main :-
    current_prolog_flag(argv, [File]),
    read_file_to_string(File, Input, []),
    build_adj(Input),
    part1(Part1Result),
    writeln(Part1Result).
    % part2(Part2Result),
    % writeln(Part2Result).

part1(Result) :-
    findall(Node, adj(Node, _), AllNodesDup),
    sort(AllNodesDup, AllNodes),
    length(AllNodes, NumNodes),
    SideLength is floor(sqrt(NumNodes)),
    CenterThreshold is SideLength-2,
    findall(Corner, (
        member(Corner, AllNodes),
        is_corner(Corner)
    ), Corners),
    member(Result, AllNodes),
    unreachable(Result, Corners, CenterThreshold).

build_adj(Input) :-
    split_string(Input, "\n", "\n", InputLines),
    maplist(build_one_adj, InputLines).

build_one_adj(Line) :-
    split_string(Line, "-", "", [Node, AdjListString]),
    split_string(AdjListString, ",", "", AdjList),
    maplist(make_adj(Node), AdjList).

make_adj(A, B) :- assertz(adj(A, B)), assertz(adj(B, A)).

neighbours(Node, Neighbours) :-
    findall(X, adj(Node, X), Neighbours).

is_corner(Node) :-
    neighbours(Node, Neighbours),
    length(Neighbours, Degree),
    Degree = 2.

:- table unreachable/3.
unreachable(Node, Sources, 0) :-
    \+ member(Node, Sources).
unreachable(Node, Sources, Steps) :- 
    Steps > 0,
    neighbours(Node, Neighbours),
    NeighboursAndSelf = [Node|Neighbours],
    NewSteps is Steps - 1,
    forall(member(Other, NeighboursAndSelf), unreachable(Other, Sources, NewSteps)).