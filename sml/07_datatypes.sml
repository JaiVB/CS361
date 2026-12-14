(* User-defined datatypes: natural numbers  (slides 45-47) *)

datatype Nat = Zero | Suc of Nat;

fun plus n Zero = n
  | plus n (Suc (p)) = Suc (plus n p);
plus (Suc (Zero)) (Suc (Zero));

fun times n Zero = Zero
  | times n (Suc (p)) = plus (times n p) n;
times (Suc (Zero)) (Suc (Zero));

fun natint Zero = 0
  | natint (Suc (n)) = natint (n) + 1;
natint (Suc (Suc (Suc (Zero))));

(* Only for n >= 0 *)
fun intnat 0 = Zero
  | intnat n = Suc (intnat (n - 1));
intnat (3);
