(* Class notes 4: Higher-order functions: map  (slides 41-43)
   map : ('a -> 'b) -> 'a list -> 'b list *)

map;

(* f : int -> int *)
fun f (x) = if x = 0 then 1 else 5;

map f [1, 2, 4];   (* val it = [5, 5, 5] : int list *)

(* Partial application (currying): map f is itself a function *)
map f;             (* val it = fn : int list -> int list *)
