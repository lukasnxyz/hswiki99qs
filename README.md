# H-99 Haskell practice

Um, I basically just prompted codex to build me a little learning test system from the H-99 wiki site so that I can learn this stuff more easily. ;)

Open [src/Exercises.hs](src/Exercises.hs), pick a function, and replace its
`undefined` with your implementation. Add a type signature when you want one.
The data types at the top are shared with the examples. Each section links to
its page on the [H-99 wiki](https://wiki.haskell.org/H-99:_Ninety-Nine_Haskell_Problems).

From the repository root, run:

```sh
cabal run
```

Cabal uses your existing GHCup defaults. The executable is called `h99`, and
Cabal supplies the `random` package for exercises 23–25.

## What the runner reports

- **Not yet implemented** (yellow) means the binding still raises the tagged
  placeholder exception.
- **Correctly implemented** (green) means every bundled check for the function passed.
- **Incorrectly implemented** (red) means a check found a mismatch, raised an
  exception, or timed out. The runner prints the first failed check for each
  function, continues through the remaining exercises, and exits with a
  nonzero status if there are any failures.

Color is enabled in a terminal. Set `NO_COLOR=1` for plain output.

Each check has a five-second timeout. A compile error appears in Cabal's output
before the runner can produce totals. If an implementation calls an unfinished
helper during a check, that check fails until the helper is implemented.

The counts are per function. The wiki has numbering gaps and some problems
ask for multiple functions, so the blank project reports **115** unimplemented
functions. Problem 38 is a manual comparison. Problems 54A and 70B are covered
by the tree data types, as described on the wiki.

`src/` contains the exercises and their placeholder. `app/` contains the
executable. [app/Main.hs](app/Main.hs) lists the examples and starts the run.
[app/Checks.hs](app/Checks.hs) evaluates the checks and prints the results.
Unordered results can be checked as
sets or against properties such as valid chess moves and optimal Huffman code
cost. The random checks cover result length, membership, and multiplicity.
Passing the examples is evidence about the tested inputs. The checks do not
measure randomness quality or enforce which algorithm you use.

A few exercises need a concrete calling convention. The truth table exercises
return rows as lists so they can be checked directly. The graph conversions use
undirected graphs, with `Edge` and `Isolated` in the friendly representation.
`paths` and `cycle` use directed edges, and `prim` takes weighted edge triples.
The exercise comments and checks show the expected argument order and result
shapes.

The previous exercise files and in-progress solutions are saved on
`archive/current-progress`.
