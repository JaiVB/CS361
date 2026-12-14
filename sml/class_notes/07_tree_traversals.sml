(* Class notes 7: Tree traversals  (slides 50-52)
   Each one returns the tree's values as a list.
   "@" appends two lists, "::" puts one element on the front.
   (Datatype, t2 and t3 repeated so this file runs on its own.) *)

datatype 'a BinaryTree = btempty
                       | bt of 'a * 'a BinaryTree * 'a BinaryTree;

val t2 = bt (2, bt (3, btempty, btempty), bt (4, btempty, btempty));
val t3 = bt (5, bt (3, btempty, btempty), bt (8, btempty, btempty));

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
