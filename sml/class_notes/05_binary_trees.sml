(* Class notes 5: Binary trees (user-defined datatype)  (slide 48)
   A tree is either empty, or a node holding a value plus a
   left subtree and a right subtree. *)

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
