(* =====================================================================
   SML Class Notes: Basics, Recursion, map, and Binary Trees
   Run in SOSML: https://sosml.org/editor
   ===================================================================== *)


(* ---------------------------------------------------------------------
   1. Basic expressions
   SML infers the type of every expression. A bare expression gets
   bound to the name "it".
   --------------------------------------------------------------------- *)

3;        (* val it = 3 : int    *)
1 + 5;    (* val it = 6 : int    *)
1.0;      (* val it = 1.0 : real *)


(* ---------------------------------------------------------------------
   2. Simple functions and type annotations
   --------------------------------------------------------------------- *)

(* double : real -> real *)
fun double (x : real) = x * 2.0;

double (3.0);   (* val it = 6.0 : real *)


(* min : real * real -> real

   Without the annotation (fun min(x, y) = ...), SML defaults the
   comparison "<" to int, so the type would be int * int -> int.
   Annotating x as real forces y to be real too. *)
fun min (x : real, y) =
  if x < y
  then x
  else y;


(* ---------------------------------------------------------------------
   3. Recursion
   --------------------------------------------------------------------- *)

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


(* ---------------------------------------------------------------------
   4. Higher-order functions: map
   map : ('a -> 'b) -> 'a list -> 'b list
   --------------------------------------------------------------------- *)

map;

(* f : int -> int *)
fun f (x) = if x = 0 then 1 else 5;

map f [1, 2, 4];   (* val it = [5, 5, 5] : int list *)

(* Partial application (currying): map f is itself a function *)
map f;             (* val it = fn : int list -> int list *)


(* ---------------------------------------------------------------------
   5. Binary trees (user-defined datatype)
   A tree is either empty, or a node holding a value plus a
   left subtree and a right subtree.
   --------------------------------------------------------------------- *)

datatype 'a BinaryTree = btempty
                       | bt of 'a * 'a BinaryTree * 'a BinaryTree;

(** empty tree **)
btempty;

(* Single node:  1 *)
val t1 = bt (1, btempty, btempty);

(* Three nodes:
        2
       / \
      3   4
*)
val t2 = bt (2, bt (3, btempty, btempty), bt (4, btempty, btempty));


(* ---------------------------------------------------------------------
   6. Binary search tree lookup
   lookup : int BinaryTree * int -> bool
   Assumes a BST: smaller values on the left, larger on the right.
   --------------------------------------------------------------------- *)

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


(* ---------------------------------------------------------------------
   7. Tree traversals
   Each one returns the tree's values as a list.
   "@" appends two lists, "::" puts one element on the front.
   --------------------------------------------------------------------- *)

(* inorder : left, root, right *)
fun inorder btempty = []
  | inorder (bt (root, left, right)) =
      inorder left @ (root :: inorder right);

(* preorder : root, left, right *)
fun preorder btempty = []
  | preorder (bt (root, left, right)) =
      root :: (preorder left @ preorder right);

(* postorder : left, right, root *)
fun postorder btempty = []
  | postorder (bt (root, left, right)) =
      (postorder left @ postorder right) @ [root];

inorder t2;     (* val it = [3, 2, 4] : int list *)
preorder t2;    (* val it = [2, 3, 4] : int list *)
postorder t2;   (* val it = [3, 4, 2] : int list *)

inorder t3;     (* val it = [3, 5, 8] : int list  (sorted, since t3 is a BST) *)