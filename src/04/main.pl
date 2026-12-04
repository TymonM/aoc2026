:- use_module("../aocutils.pl").
:- use_module(library(readutil)).
:- initialization(main, main).

main :-
    current_prolog_flag(argv, [File]),
    read_file_to_string(File, Input, []),
    part1(Input, Part1Result),
    writeln(Part1Result),
    part2(Input, Part2Result),
    writeln(Part2Result).

part1(Input, Result) :-
    split_string(Input, "\n", "\n", InputLines),
    maplist(string_chars, InputLines, InputChars),
    maplist(wrap_barcode, InputChars, Barcodes),
    maplist(shortest_template, Barcodes, ValidTemplates),
    maplist(length, ValidTemplates, TemplateLengths),
    sumlist(TemplateLengths, Result).

part2(Input, Result) :-
    split_string(Input, "\n", "\n", InputLines),
    atomics_to_string(InputLines, ConcatInput),
    part1(ConcatInput, Result).

wrap_barcode(Chars, barcode(Chars)).

shortest_template(Barcode, Template) :- 
    % find templates of any length, n^2
    between(1, inf, L),
    repeat('?', L, Template),
    append(Template, Tail, TemplateDiffList),
    valid_template(Barcode, TemplateDiffList-Tail).

valid_template(barcode([]), _).
valid_template(barcode([X|RestBarcode]), [Y|RestTemplate]-TailTemplate) :-
    (X = Y ; X = '?'),
    !,
    TailTemplate = [Y|NewTail],
    valid_template(barcode(RestBarcode), RestTemplate-NewTail).
valid_template(barcode([X|RestBarcode]), ['?'|RestTemplate]-TailTemplate) :-
    % learn the character X from now on
    TailTemplate = [X|NewTail],
    valid_template(barcode(RestBarcode), RestTemplate-NewTail).