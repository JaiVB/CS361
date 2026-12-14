use "tests/check.sml";
use "01_expressions.sml";

check "slide 7: f(2,3) = 8.5" (near (f (2.0, 3.0), 8.5));
check "f(~3,0) = 10.5" (near (f (~3.0, 0.0), 10.5));
check "3 + 2 = 5" (3 + 2 = 5);
check "sqrt 2 squared is 2" (near (Math.sqrt 2.0 * Math.sqrt 2.0, 2.0));
check "not true" (not (true) = false);
check "andalso / orelse" ((true andalso false) = false andalso (true orelse false));
check "three = 3, five = 5, sum = 8" (three = 3 andalso five = 5 andalso three + five = 8);

finish ();
