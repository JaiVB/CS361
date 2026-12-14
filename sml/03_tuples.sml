(* Tuples  (slides 22-23) *)

val t1 = (1, 2, 3);          (* int * int * int *)
val t2 = (4, (5.0, 6));      (* int * (real * int) *)
val t3 = (7, 8.0, "nine");   (* int * real * string *)

#1 (t1);
#1 (t2);
#2 (t2);
#2 (#2 (t2));
#3 (t3);
(* #4 (t3) is a type error: see errors/tuple_index.sml *)
