use "tests/check.sml";
use "05_equality_patterns.sml";

check "slide 36 equalities" ((1, 2) <> (2, 3) andalso [1, 2] <> [1, 2, 3]);
check "reverse" (reverse ["a", "b", "c"] = ["c", "b", "a"]);
check "fact 0, 5, 10" (fact 0 = 1 andalso fact 5 = 120 andalso fact 10 = 3628800);
check "reverse1 works on reals"
  (ListPair.allEq near (reverse1 [1.5, 2.5, 3.5], [3.5, 2.5, 1.5]));
check "reverse1 works on ints and empty list"
  (reverse1 (range (1, 20)) = List.rev (range (1, 20)) andalso null (reverse1 ([] : int list)));

finish ();
