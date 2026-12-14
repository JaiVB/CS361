(* Class notes 6: Binary search tree lookup  (slide 49)
   lookup : int BinaryTree * int -> bool
   Assumes a BST: smaller values on the left, larger on the right.
   (Datatype and t2 repeated from file 05 so this file runs on its own.) *)

datatype 'a BinaryTree = btempty
                       | bt of 'a * 'a BinaryTree * 'a BinaryTree;

val t2 = bt (2, bt (3, btempty, btempty), bt (4, btempty, btempty));

fun lookup (btempty, _) = false
  | lookup (bt (root : int, left, right), x : int) =
      if x = root then true
      else if x <= root then lookup (left, x)
      else lookup (right, x);

(* A proper BST to test lookup on:
        5
       / \
      3   8
*)
val t3 = bt (5, bt (3, btempty, btempty), bt (8, btempty, btempty));

lookup (t3, 8);   (* val it = true  : bool *)
lookup (t3, 4);   (* val it = false : bool *)

(* Note: t2 is NOT a BST (3 is on the left of 2), so
   lookup (t2, 3) returns false even though 3 is in the tree. *)
