use "tests/check.sml";
use "04_lists.sml";

val samples = [[], [1], [2, 1], [1, 2, 3], [5, 5, 5], [~1, 0, 7, 3, 3], range (1, 50)];
fun forAll p = List.all p samples;

check "hd / tl" (hd [1, 2, 3] = 1 andalso tl [1, 2, 3] = [2, 3]);
check "hd [] raises Empty" ((ignore (hd ([] : int list)); false) handle Empty => true);
check "tl [] raises Empty" ((ignore (tl ([] : int list)); false) handle Empty => true);
check "cons" (5 :: [] = [5] andalso [1, 2] :: [[3], [4, 5, 6, 7]] = [[1, 2], [3], [4, 5, 6, 7]]);
check "list equality depends on order" ([1, 2] <> [2, 1] andalso tl [1] = []);
check "concat slide example" (concat ([1, 2], [3, 4, 5]) = [1, 2, 3, 4, 5]);
check "concat matches @ on every pair of samples"
  (forAll (fn a => forAll (fn b => concat (a, b) = a @ b)));
check "length [1,2,3] = 3" (length [1, 2, 3] = 3);
check "length counts outer elements only" (length [[5], [4], [3], [2, 1]] = 4);
check "length matches List.length" (forAll (fn a => length a = List.length a));
check "doubleall slide example" (doubleall [1, 3, 5, 7] = [2, 6, 10, 14]);
check "doubleall matches map" (forAll (fn a => doubleall a = map (fn x => 2 * x) a));
check "reverse [1,2,3]" (reverse [1, 2, 3] = [3, 2, 1]);
check "reverse matches List.rev" (forAll (fn a => reverse a = List.rev a));
check "reverse twice is identity" (forAll (fn a => reverse (reverse a) = a));

finish ();
