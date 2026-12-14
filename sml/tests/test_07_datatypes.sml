use "tests/check.sml";
use "07_datatypes.sml";

(* Nat is an equality type, so results can be compared directly *)
val ns = range (0, 15);
fun forPairs p = List.all (fn a => List.all (fn b => p (a, b)) ns) ns;

check "plus 1 1 = 2" (plus (Suc Zero) (Suc Zero) = Suc (Suc Zero));
check "times 1 1 = 1" (times (Suc Zero) (Suc Zero) = Suc Zero);
check "natint 3" (natint (Suc (Suc (Suc Zero))) = 3);
check "intnat 3" (intnat 3 = Suc (Suc (Suc Zero)));
check "natint (intnat n) = n" (List.all (fn n => natint (intnat n) = n) ns);
check "plus matches + for 0..15"
  (forPairs (fn (a, b) => natint (plus (intnat a) (intnat b)) = a + b));
check "times matches * for 0..15"
  (forPairs (fn (a, b) => natint (times (intnat a) (intnat b)) = a * b));

finish ();
