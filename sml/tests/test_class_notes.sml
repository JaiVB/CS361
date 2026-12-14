(* The class-notes files: every file must load, and the values must match. *)
use "tests/check.sml";
use "class_notes/01_basic_expressions.sml";
use "class_notes/02_simple_functions.sml";
check "class double 3.0 = 6.0" (near (double 3.0, 6.0));
check "class min" (near (min (2.0, 9.0), 2.0) andalso near (min (9.0, 2.0), 2.0));
use "class_notes/03_recursion.sml";
check "fib 27 = 196418" (fib 27 = 196418);
check "fib 0, 1, 10" (fib 0 = 0 andalso fib 1 = 1 andalso fib 10 = 55);
check "sum 10 = 55" (sum 10 = 55);
check "sum n = n(n+1)/2"
  (List.all (fn n => sum n = n * (n + 1) div 2) (range (0, 100)));
use "class_notes/04_higher_order_map.sml";
check "map f [1,2,4] = [5,5,5]" (map f [1, 2, 4] = [5, 5, 5]);
use "class_notes/05_binary_trees.sml";
use "class_notes/06_bst_lookup.sml";
check "class lookup" (lookup (t3, 8) andalso not (lookup (t3, 4)));
check "t2 is not a search tree, so lookup misses 3" (not (lookup (t2, 3)));
use "class_notes/07_tree_traversals.sml";
check "class traversals"
  (inorder t2 = [3, 2, 4] andalso preorder t2 = [2, 3, 4]
   andalso postorder t2 = [3, 4, 2] andalso inorder t3 = [3, 5, 8]);
use "class_notes/00_all_class_notes.sml";
check "combined notes file loads" (sum 10 = 55);
finish ();
