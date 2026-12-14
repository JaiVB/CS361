use "tests/check.sml";
use "02_functions.sml";

check "double 222 = 444" (double 222 = 444);
check "double 0 and negative" (double 0 = 0 andalso double ~7 = ~14);
check "max(3,2,2) = 3" (max (3, 2, 2) = 3);
check "max agrees with Int.max on all triples from ~3..3"
  (List.all (fn x => List.all (fn y => List.all (fn z =>
     max (x, y, z) = Int.max (x, Int.max (y, z)))
     (range (~3, 3))) (range (~3, 3))) (range (~3, 3)));
check "factorial 0, 5, 10" (factorial 0 = 1 andalso factorial 5 = 120 andalso factorial 10 = 3628800);
check "factorial n = n * factorial (n-1), n = 1..12"
  (List.all (fn n => factorial n = n * factorial (n - 1)) (range (1, 12)));
check "slide gcd values: 6, 1, 1, 5"
  (gcd (12, 30) = 6 andalso gcd (1, 20) = 1 andalso
   gcd (126, 2357) = 1 andalso gcd (125, 56345) = 5);
fun bruteGcd (m, n) =
  List.foldl (fn (d, best) => if m mod d = 0 andalso n mod d = 0 then d else best)
             1 (range (1, Int.min (m, n)));
check "gcd matches brute force for all pairs 1..60"
  (List.all (fn m => List.all (fn n => gcd (m, n) = bruteGcd (m, n))
     (range (1, 60))) (range (1, 60)));

finish ();
