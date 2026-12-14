(* Slide 18: this must be REJECTED by the type checker. *)
fun double (x) = 2 * x;
val _ = print "SETUP_OK\n";
double (2.0);
