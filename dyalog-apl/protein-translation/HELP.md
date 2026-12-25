# Help

## Running the tests

To run the tests from the command line, run this in the exercise folder:

```shell
dyalogscript runtests.apls
```

To run them in a Dyalog session, link the exercise folder and run DTest on the test namespace.
For the Leap exercise, that is:

```apl
      ]LINK.Create # /path/to/leap
      ]DTest Leap_tests
```

DTest lists every test that failed.
If all the tests pass, DTest says how many tests passed.

## Submitting your solution

You can submit your solution using the `exercism submit ProteinTranslation.apln` command.
This command will upload your solution to the Exercism website and print the solution page's URL.

It's possible to submit an incomplete solution which allows you to:

- See how others have completed the exercise
- Request help from a mentor

## Need to get help?

If you'd like help solving the exercise, check the following pages:

- The [Dyalog APL track's documentation](https://exercism.org/docs/tracks/dyalog-apl)
- The [Dyalog APL track's programming category on the forum](https://exercism.org/forum/search?q=track:dyalog-apl)
- [Exercism's programming category on the forum](https://exercism.org/forum/programming)
- The [Frequently Asked Questions](https://exercism.org/docs/using/faqs)

Should those resources not suffice, you could submit your (incomplete) solution to request mentoring.

To get help with Dyalog APL, you can use these resources:

- In Exercism's online editor, type a backtick (`` ` ``) to pick an APL glyph from a list.
- The APL Wiki explains [how to type APL glyphs][typing-glyphs].
- [Dyalog's documentation][docs] covers the whole language, and the [online help][help] has a page for each built-in function.
- [APLcart][aplcart] is a searchable collection of APL expressions for common tasks.
- The [APL Orchard][orchard] is a chat room where APL users answer questions.
- [APL Farm][apl-farm] is a Discord server for array languages.
- On the [Dyalog Forums][forums], Dyalog's developers and users answer questions.
- [Stack Overflow][stack-overflow] has questions tagged `apl`, and you can search them or ask your own.

[typing-glyphs]: https://apl.wiki/Typing_glyphs#Prefix_key
[docs]: https://docs.dyalog.com
[help]: https://help.dyalog.com/latest/
[aplcart]: https://aplcart.info
[orchard]: https://apl.chat
[apl-farm]: https://apl.wiki/APL_Farm
[forums]: https://forums.dyalog.com
[stack-overflow]: https://stackoverflow.com/questions/tagged/apl