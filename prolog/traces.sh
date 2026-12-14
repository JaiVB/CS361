#!/bin/sh
# Regenerates traces/*.txt: SWI-Prolog traces of the worked examples on the slides.
cd "$(dirname "$0")" || exit 1
mkdir -p traces
t() {   # $1 = output name, $2 = program, $3 = predicates to trace, $4 = query
  { echo "?- $4."
    goals=""
    for p in $3; do goals="$goals trace($p),"; done
    swipl -q -g "leash(-all), $goals findall(($4), ($4), As), nodebug, forall(member(A, As), (write('answer: '), writeq(A), nl)), length(As, N), format('~w answer(s)~n', [N])" -t halt "$2" 2>&1
  } | grep -v '^% ' | sed 's/_[0-9][0-9]*/_G/g' > "traces/$1.txt"
}
t factorial_4            5_recursion.pl      factorial/2 "factorial(4,X)"
t bsort_5231             7_cut.pl            bsort/2     "bsort([5,2,3,1],S)"
t talkswith_bob_allen    4_speaks.pl         speaks/2    "talkswith(bob,allen)"
t talkswith_who_allen    4_speaks.pl         speaks/2    "talkswith(Who,allen)"
t append_slide           6_lists.pl          append/3    "append([english,russian],[spanish],L)"
t grandparent_victoria   2_logic_programs.pl p/2         "g(victoria,george5)"
t propositional_c        2_logic_programs.pl "c/0 a/0 b/0 e/0 f/0" "c"
