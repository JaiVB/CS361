(* Defining functions, explicit and recursive  (slides 17-20) *)

(* int -> int *)
fun double (x) = 2 * x;
double (222);

(* int * int * int -> int *)
fun max (x : int, y : int, z : int) =
  if ((x > y) andalso (x > z)) then x
  else (if (y > z) then y else z);
max (3, 2, 2);

(* int -> int.  Only for x >= 0: a negative x never reaches the base case. *)
fun factorial (x) = if x = 0 then 1
                    else x * factorial (x - 1);
factorial (5);
factorial (10);

(* int * int -> int, for two positive integers *)
fun gcd (m, n) : int = if m = n then n
                       else if m > n then gcd (m - n, n)
                       else gcd (m, n - m);
gcd (12, 30);
gcd (1, 20);
gcd (126, 2357);
gcd (125, 56345);
