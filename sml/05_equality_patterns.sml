(* Equality types and pattern matching  (slides 36-40) *)

(* Slide 36.  1.2 = 1.2 is a type error: see errors/real_equality.sml *)
(1, 2) = (2, 3);
[1, 2] = [1, 2, 3];
[1, 2] <> [1, 2, 3];

(* Slide 35's version, which needs an equality type (''a) *)
fun reverse (L) =
  if L = nil then nil
  else reverse (tl (L)) @ [hd (L)];

(* Slide 39 *)
fun fact (0) = 1
  | fact (n) = n * fact (n - 1);

(* Slide 40: reverse1 works on ANY list, including reals.
   FIX: the slide's second clause calls reverse (L), which would force the
   equality type ''a again. It has to call reverse1 (L). *)
fun reverse1 (nil) = nil
  | reverse1 (x :: L) = reverse1 (L) @ [x];
reverse1 [1.5, 2.5, 3.5];
