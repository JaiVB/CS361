(* Slide 23: this must be REJECTED by the type checker. *)
val t3 = (7, 8.0, "nine");
val _ = print "SETUP_OK\n";
#4 (t3);
