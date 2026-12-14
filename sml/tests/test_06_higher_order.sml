use "tests/check.sml";
use "06_higher_order.sml";

val xs = range (~10, 10);
check "reverse by patterns matches List.rev" (reverse xs = List.rev xs);
check "apply square" (apply (square, [2, 3, 4]) = [4, 9, 16]);
check "apply double" (apply (double, [1, 3, 5, 7]) = [2, 6, 10, 14]);
check "apply matches map" (apply (square, xs) = map square xs);
check "apply on empty list" (null (apply (square, [])));
check "exp 2^10, x^0" (exp (2, 10) = 1024 andalso exp (7, 0) = 1);
check "exp1 (curried) agrees with exp"
  (List.all (fn x => List.all (fn y => exp1 x y = exp (x, y)) (range (0, 6))) (range (~5, 5)));
check "partial application: powers of 3 and 10" (powersOf3 4 = 81 andalso powersOf10 3 = 1000);

finish ();
