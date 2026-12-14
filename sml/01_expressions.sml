(* Expressions, simple types and value bindings  (slides 7, 13-16) *)

(* Slide 7: f(x, y) = x^2 + y + 1.5 *)
fun f (x, y) = x * x + y + 1.5;

(* Slides 13-14: the basic cycle and built-in operators *)
3;
3 + 2;
Math.sqrt (2.0);    (* the slide writes sqrt(2.0); it lives in Math *)
not (true);
true andalso false;
true orelse false;

(* Slide 15: simple types *)
~1.2;
1.5e12;
~12;
14;
3 + 5;
"nine";
"";
not (true);

(* Slide 16: binding names to values *)
val three = 3;
three;
val five = 3 + 2;
three + five;
