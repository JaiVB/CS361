(* Class notes 2: Simple functions and type annotations  (slides 17-18) *)

(* double : real -> real *)
fun double (x : real) = x * 2.0;

double (3.0);   (* val it = 6.0 : real *)


(* min : real * real -> real

   Without the annotation (fun min(x, y) = ...), SML defaults the
   comparison "<" to int, so the type would be int * int -> int.
   Annotating x as real forces y to be real too. *)
fun min (x : real, y) =
  if x < y
  then x
  else y;
