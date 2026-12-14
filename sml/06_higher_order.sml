(* Higher-order, curried and partially applied functions  (slides 38, 41-44) *)

(* Slide 38: reverse by patterns, 'a list -> 'a list *)
fun reverse (nil) = nil
  | reverse (x :: xs) = reverse (xs) @ [x];

(* Slide 41 *)
fun apply (f, L) =
  if (L = []) then []
  else f (hd (L)) :: (apply (f, tl (L)));

fun square (x) = (x : int) * x;
apply (square, [2, 3, 4]);

(* Slide 42 *)
fun double (x) = 2 * x;
apply (double, [1, 3, 5, 7]);
map double [1, 3, 5, 7];     (* the predefined, curried version *)

(* Slide 43: exp takes a tuple.  y must be >= 0. *)
fun exp (x, 0) = 1
  | exp (x, y) = x * exp (x, y - 1);

(* Curried form.
   FIX: the slide writes  x * exp1 x y-1, which SML reads as
   (x * (exp1 x y)) - 1 and never terminates. y - 1 needs parentheses. *)
fun exp1 x 0 = 1
  | exp1 x y = x * exp1 x (y - 1);

(* Slide 44: partial application *)
val powersOf3 = exp1 3;
val powersOf10 = exp1 10;
powersOf3 4;
powersOf10 3;
