(* Tiny test harness: standard SML only, so it runs on SML/NJ and Poly/ML. *)
val passed = ref 0;
val failed = ref 0;

fun check name ok =
  if ok
  then (passed := !passed + 1; print ("  PASS  " ^ name ^ "\n"))
  else (failed := !failed + 1; print ("  FAIL  " ^ name ^ "\n"));

(* true when two reals agree to within rounding *)
fun near (a : real, b : real) = Real.abs (a - b) < 1E~9;

(* [a, a+1, ..., b] *)
fun range (a, b) = if a > b then [] else a :: range (a + 1, b);

fun finish () =
  (print ("RESULT: " ^ Int.toString (!passed) ^ " passed, " ^
          Int.toString (!failed) ^ " failed\n");
   OS.Process.exit (if !failed = 0 then OS.Process.success
                    else OS.Process.failure));
