# CS 361: Programming Languages

All the SML and Prolog code from the course slides, with tests.

## Layout

```
sml/            slide code, one file per topic
  errors/       slide examples that are supposed to be rejected
  tests/        tests and their saved output
  class_notes/  code written from the class notes
prolog/         slide code, one file per topic
  tests/        tests and their saved output
  traces/       execution traces of the worked examples
```

## Running

Needs [SWI-Prolog](https://www.swi-prolog.org) and [SML/NJ](https://www.smlnj.org) or [Poly/ML](https://www.polyml.org).

```
sh run_all_tests.sh          # everything (on Windows, use Git Bash)
cd sml && sml 04_lists.sml   # load one SML topic
cd prolog && swipl 1_likes.pl
```

## Slide coverage

| SML file | Slides | Contents |
|---|---|---|
| `01_expressions.sml` | 7, 13-16 | `f(x,y)`, expressions, simple types, `val` |
| `02_functions.sml` | 17-20 | `double`, `max`, `factorial`, `gcd` |
| `03_tuples.sml` | 22-23 | tuples and `#i` |
| `04_lists.sml` | 24-35 | `hd`, `tl`, `::`, `concat`, `length`, `doubleall`, `reverse` |
| `05_equality_patterns.sml` | 36, 39-40 | equality types, `fact`, `reverse1` |
| `06_higher_order.sml` | 38, 41-44 | pattern `reverse`, `apply`, `exp`, `exp1`, partial application |
| `07_datatypes.sml` | 45-47 | `Nat`: `plus`, `times`, `natint`, `intnat` |
| `08_binary_trees.sml` | 48-55 | tree helpers, `lookup`, traversals, sample trees |
| `errors/` | 18, 23, 24, 28, 36, 40 | type errors |

| Prolog file | Contents |
|---|---|
| `0_predicate_logic.pl` | syllogism and resolution examples (unification is in its test) |
| `1_likes.pl` | `likes` facts and queries |
| `2_logic_programs.pl` | propositional program and royal family |
| `3_explicit_definitions.pl` | `f` and `g` |
| `4_speaks.pl` | `speaks` and `talkswith` |
| `5_recursion.pl` | `factorial` and `fib` |
| `6_lists.pl` | `member` and `append` |
| `7_cut.pl` | cut and bubble sort |

The Prolog built-ins listed on the slides are checked in `prolog/tests/test_builtins.pl`.
The Haskell, C, Scheme, Logo, Mathematica and Matlab comparison snippets are not included.

## How it was tested

- **Slide results:** where a slide shows an answer, a test asserts it.
- **Independent checks:** functions are compared with a built-in or brute-force version over many inputs (`gcd` on all pairs 1-60, `bsort` on every list up to length 6 over four values).
- **Errors:** each slide type error must be rejected by the compiler.
- **Two SML compilers:** SML/NJ and Poly/ML.
- **Saved output:** `sml/tests/results-*.txt`, `prolog/tests/results.txt`, `prolog/traces/`.
- **GitHub Actions** reruns everything on each push.

## Where the slides needed fixing

| Slide | Problem | Fix |
|---|---|---|
| SML 14 | `sqrt(2.0)` is not defined at top level in standard SML | `Math.sqrt` |
| SML 40 | `reverse1` calls `reverse`, so it cannot reverse reals | calls `reverse1` |
| SML 43 | `exp1 x y-1` means `(exp1 x y) - 1` and never terminates | `exp1 x (y-1)` |
| Predicate logic, resolution | conclusion says `bob` | should be `jim` |
| Prolog, lists | second clause is named `append1` | `append` |
| Prolog, cut | `f(X,5) :- .` is a syntax error | `f(_,5).` |
| Prolog, cut | the cut version is not identical to the `X>0` version: `f(-3,Y)` and `f(0,5)` succeed | kept as taught; tests show the difference |

## Limits

- `factorial`, `exp`, `intnat` expect non-negative arguments, and `gcd` positive ones, as on the slides.
- SML integer size depends on the compiler, so large factorials can raise `Overflow`.
