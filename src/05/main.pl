:- use_module("../aocutils.pl").
:- use_module(library(readutil)).
:- initialization(main, main).
:- use_module("input.pl").

main :-
    part1(Part1Result),
    writeln(Part1Result),
    part2(Part2Result),
    writeln(Part2Result).

part1(Result) :-
    findall(X, (
        between(0,3,Steps),
        reachable(X, Steps)
    ), ReverseReachableStrings),
    maplist(reverse, ReverseReachableStrings, ReachableStrings),
    maplist(safe_digits, ReachableStrings, SafeReachableStrings),
    maplist(number_chars, Reachables, SafeReachableStrings),
    sort(Reachables, DistinctReachables),
    sumlist(DistinctReachables, Result).

part2(Result) :-
    findall(X, (
        between(0,12,Steps), % 12 is just a guess at the maximum number of steps
        reachable(X, Steps)
    ), ReverseReachableStrings),
    maplist(reverse, ReverseReachableStrings, ReachableStrings),
    maplist(safe_digits, ReachableStrings, SafeReachableStrings),
    maplist(number_chars, Reachables, SafeReachableStrings),
    sort(Reachables, DistinctReachables),
    sumlist(DistinctReachables, Result).

% empty array should be zero for number_chars
safe_digits([], ['0']) :- !.
safe_digits(X, X).

% memoise
:- table reachable/2.
% base case
reachable([], 0).

% append
reachable([A|Rest], Steps) :-
    Steps > 0,
    key_append(A),
    FromSteps is Steps - 1,
    reachable(Rest, FromSteps),
    between(0, 4, Length), % can't exceed 4 digits
    length([A|Rest], Length).

% multiply
reachable(Chars, Steps) :-
    Steps > 0,
    FromSteps is Steps-1,
    reachable(FromChars, FromSteps),
    length(FromChars, FromLength),
    between(1, inf, FromLength), % don't multiply 0, the empty array
    reverse(FromChars, FromRevChars),
    number_chars(FromNumber, FromRevChars),
    key_mul(Fact),
    Number is FromNumber * Fact,
    number_chars(Number, RevChars),
    reverse(Chars, RevChars),
    between(0, 4, Length), % can't exceed 4 digits
    length(Chars, Length).

% divide
reachable(Chars, Steps) :-
    Steps > 0,
    FromSteps is Steps-1,
    reachable(FromChars, FromSteps),
    length(FromChars, FromLength),
    between(1, 4, FromLength), % don't divide 0/x, useless
    reverse(FromChars, FromRevChars),
    number_chars(FromNumber, FromRevChars),
    key_div(Div),
    Number is FromNumber // Div,
    number_chars(Number, RevChars),
    reverse(Chars, RevChars).

% substitute
reachable(Chars, Steps) :-
    Steps > 0,
    FromSteps is Steps-1,
    reachable(FromChars, FromSteps),
    key_substitute(A, B),
    replace(FromChars, A, B, Chars).

% substitute 0
reachable([A], 1) :- key_substitute('0', A).

% octal
reachable(Chars, Steps) :-
    Steps > 0,
    key_oct(),
    FromSteps is Steps-1,
    reachable(FromChars, FromSteps),
    length(FromChars, FromLength),
    between(1, inf, FromLength), % don't convert 0 to octal, useless
    reverse(FromChars, FromRevChars),
    number_chars(FromNumber, FromRevChars),
    format(atom(Number), '~8r', [FromNumber]),
    string_chars(Number, RevChars),
    reverse(Chars, RevChars),
    between(0, 4, Length), % can't exceed 4 digits
    length(Chars, Length).


% backspace
reachable(Chars, Steps) :-
    Steps > 0,
    key_backspace(),
    FromSteps is Steps-1,
    reachable([_|Chars], FromSteps).