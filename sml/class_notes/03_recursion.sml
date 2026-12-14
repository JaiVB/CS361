(* Class notes 3: Recursion  (slide 19 shows factorial; fib and sum are
   the class examples) *)

(* fib : int -> int
   Naive recursion: each call makes two more calls, so it is
   exponential time. In SOSML, fib(27) works but fib(28) / fib(29)
   hit "Execution terminated due to time limit violation". *)
fun fib (n) =
  if n = 0 orelse n = 1
  then n
  else fib (n - 1) + fib (n - 2);

fib (27);   (* val it = 196418 : int *)
(* fib (28); fib (29);  -> time limit violation in SOSML *)


(** Write a function that computes the sum of the
    first n numbers in a recursive way. Call it sum.

    Type of sum : T1 -> T2
    T1 is the type of n, so int
    T2 is the type of the result, so int
    => int -> int
**)
fun sum (n) =
  if n = 0
  then 0
  else n + sum (n - 1);

sum (10);   (* val it = 55 : int *)
