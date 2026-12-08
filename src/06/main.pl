:- use_module("../aocutils.pl").
:- use_module(library(readutil)).
:- initialization(main, main).

main :-
    current_prolog_flag(argv, [File]),
    read_file_to_string(File, Input, []),
    build_adj(Input),
    part1(Part1Result),
    writeln(Part1Result),
    part2(Part2Result),
    writeln(Part2Result).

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

part2(Result) :-
    % setup
    findall(Node, adj(Node, _), AllNodesDup),
    sort(AllNodesDup, AllNodes),
    length(AllNodes, NumNodes),
    SideLength is floor(sqrt(NumNodes)),
    findall(Corner, (
        member(Corner, AllNodes),
        is_corner(Corner)
    ), Corners),

    % find the orientation
    permutation(Corners, PermutedCorners),
    node_at(XOne-YOne, PermutedCorners, SideLength, AllNodes, "1"),
    node_at(XTwo-YTwo, PermutedCorners, SideLength, AllNodes, "2"),
    one_target(XOneTarget-YOneTarget),
    two_target(XTwoTarget-YTwoTarget),

    % find the offset
    DX is XOne - XTwo,
    DY is YOne - YTwo,
    Target_DX is XOneTarget - XTwoTarget,
    Target_DY is YOneTarget - YTwoTarget,
    DX is Target_DX,
    DY is Target_DY,
    OffsetX is XOneTarget - XOne,
    OffsetY is YOneTarget - YOne,

    % apply it to the goal
    node_goal(Goal),
    node_at(XGoal-YGoal, PermutedCorners, SideLength, AllNodes, Goal),
    XGoalFinal is XGoal + OffsetX,
    YGoalFinal is YGoal + OffsetY,
    atomics_to_string([XGoalFinal, YGoalFinal], ",", Result).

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
unreachable(_, _, -1).
unreachable(Node, Sources, 0) :-
    \+ member(Node, Sources).
unreachable(Node, Sources, Steps) :- 
    Steps > 0,
    neighbours(Node, Neighbours),
    NeighboursAndSelf = [Node|Neighbours],
    NewSteps is Steps - 1,
    forall(member(Other, NeighboursAndSelf), unreachable(Other, Sources, NewSteps)).

node_at(X-Y, [UL, UR, DL, DR], SideLength, AllNodes, Node) :-
    MaxX is SideLength - 1,
    between(0, MaxX, X),
    between(0, MaxX, Y),
    DistUL is X + Y - 1,
    DistUR is X + (SideLength-1 - Y) - 1,
    DistDL is (SideLength-1 - X) + Y - 1,
    DistDR is (SideLength-1 - X) + (SideLength-1 - Y) - 1,
    member(Node, AllNodes),
    (
        unreachable(Node, [UL], DistUL),
        unreachable(Node, [UR], DistUR),
        unreachable(Node, [DL], DistDL),
        unreachable(Node, [DR], DistDR)
    ).

% sample targets
% one_target(11-20).
% two_target(10-22).
% input targets
one_target(47-30).
two_target(29-59).
node_goal("2026").