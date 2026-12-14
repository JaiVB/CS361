(* Slide 40: this must be REJECTED by the type checker. *)
fun reverse (L) = if L = nil then nil else reverse (tl (L)) @ [hd (L)];
val _ = print "SETUP_OK\n";
reverse [1.5, 2.5];
