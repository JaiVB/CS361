use "tests/check.sml";
use "03_tuples.sml";

check "#1 t1 = 1" (#1 t1 = 1);
check "#1 t2 = 4" (#1 t2 = 4);
check "#2 t2 = (5.0, 6)" (near (#1 (#2 t2), 5.0) andalso #2 (#2 t2) = 6);
check "#3 t3 = nine" (#3 t3 = "nine");

finish ();
