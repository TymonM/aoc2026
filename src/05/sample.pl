:- module(sample, [
    key_append/1,
    key_mul/1,
    key_div/1,
    key_substitute/2,
    key_oct/0,
    key_backspace/0
]).

% [9] [*9] [/2] [1->9] [oct] [bksp]
key_append('9').
key_mul(9).
key_div(2).
key_substitute('1','9').
key_oct().
key_backspace().