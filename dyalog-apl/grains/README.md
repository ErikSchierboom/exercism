# Grains

Welcome to Grains on Exercism's Dyalog APL Track.
If you need help running the tests or submitting your code, check out `HELP.md`.

## Introduction

There once was a wise servant who saved the life of a prince.
The king promised to pay whatever the servant could dream up.
Knowing that the king loved chess, the servant told the king he would like to have grains of wheat.
One grain on the first square of a chessboard, with the number of grains doubling on each successive square.

## Instructions

Calculate the number of grains of wheat on a chessboard.

A chessboard has 64 squares.
Square 1 has one grain, square 2 has two grains, square 3 has four grains, and so on, doubling each time.

Write code that calculates:

- the number of grains on a given square
- the total number of grains on the chessboard

## Large numbers

The total number of grains on the board is 18446744073709551615, which is too large for Dyalog's normal numbers.
Dyalog holds whole numbers up to 2147483647 as integers, and stores anything larger as a 64-bit float.
A float holds large whole numbers only approximately, so the last digits of the total would be wrong.

To get the total exactly, use `big` from Dyalog's [`dfns` workspace][big].
`big` is an operator that does arithmetic on whole numbers of any size.
Its arguments are numbers or character vectors of digits, and it returns a character vector of digits:

```apl
      '18446744073709551615' +big 1
18446744073709551616
```

To use `big` in your solution, copy it into the `Grains` namespace at the top of `Grains.apln`:

```apl
:Namespace Grains
    'big'⎕CY'dfns'
```

`Total` returns the total as a character vector of digits, which is what `big` returns.

[big]: https://dfns.dyalog.com/n_big.htm

## Source

### Created by

- @erikschierboom

### Based on

The CodeRanch Cattle Drive, Assignment 6 - https://web.archive.org/web/20240908084142/https://coderanch.com/wiki/718824/Grains