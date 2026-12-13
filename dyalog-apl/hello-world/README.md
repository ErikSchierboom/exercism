# Hello World

Welcome to Hello World on Exercism's Dyalog APL Track.
If you need help running the tests or submitting your code, check out `HELP.md`.

## Instructions

The classical introductory exercise.
Just say "Hello, World!".

["Hello, World!"][hello-world] is the traditional first program for beginning programming in a new language or environment.

The objectives are simple:

- Modify the provided code so that it produces the string "Hello, World!".
- Run the test suite and make sure that it succeeds.
- Submit your solution and check it at the website.

If everything goes well, you will be ready to fetch your first real exercise.

[hello-world]: https://en.wikipedia.org/wiki/%22Hello,_world!%22_program

## Your solution file

Your solution goes in `HelloWorld.apln`.
This file defines a namespace, `HelloWorld`, and the tests call the function `HelloWorld` inside it.
Every exercise on this track works the same way.

Inside the namespace, you can define a function in either of two ways.
For example, a function `Double` that doubles its argument can be written as a dfn, with the code in braces:

```apl
    Double←{2×⍵}
```

It can also be written tacitly, as a train or a derived function:

```apl
    Double←2∘×
```

Use whichever style suits the problem.
You can also add other functions to the namespace and call them from your solution.

## Source

### Created by

- @erikschierboom

### Based on

This is an exercise to introduce users to using Exercism - https://en.wikipedia.org/wiki/%22Hello,_world!%22_program