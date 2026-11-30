:- use_module(library(readutil)).
:- initialization(main, main).

main :-
    current_prolog_flag(argv, [File]),
    read_file_to_string(File, Input, []),
    string_chars(Input, Chars),
    part1(Chars, Part1Result),
    writeln(Part1Result).

part1(Chars, Result) :-
    maplist(delta, Chars, Deltas),
    sumlist(Deltas, Result).

delta('(', 1).
delta(')', -1).