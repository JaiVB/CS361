use "tests/check.sml";
use "08_binary_trees.sml";

check "slide 49 lookups"
  (lookup (Tree, 6) andalso not (lookup (Tree, 1)) andalso lookup (Tree, 8)
   andalso not (lookup (Tree, 9)) andalso not (lookup (btempty, 6)));
check "lookup is true exactly for the keys of Tree, ~2..12"
  (List.all (fn k => lookup (Tree, k) = List.exists (fn v => v = k) [2, 3, 5, 6, 7, 8])
            (range (~2, 12)));

check "left_subtree / right_subtree / label"
  (label Tree = 2 andalso label (right_subtree Tree) = 3
   andalso label (left_subtree Tree3) = 4 andalso label (right_subtree Tree3) = 12);
check "subtrees of an empty tree are empty"
  (left_subtree (btempty : int BinaryTree) = btempty
   andalso right_subtree (btempty : int BinaryTree) = btempty);
check "label btempty raises the exception"
  ((ignore (label (btempty : int BinaryTree)); false) handle label_has_nil_argument => true);

check "inorder Tree" (inorder Tree = [2, 3, 5, 6, 7, 8]);
check "preorder Tree" (preorder Tree = [2, 3, 7, 6, 5, 8]);
check "postorder Tree" (postorder Tree = [5, 6, 8, 7, 3, 2]);
check "inorder Expression"
  (inorder Expression = ["2","+","5","*","3","*","4","+","1","*","6"]);
check "preorder Expression"
  (preorder Expression = ["+","*","+","2","5","*","3","4","*","1","6"]);
check "postorder Expression"
  (postorder Expression = ["2","5","+","3","4","*","*","1","6","*","+"]);
check "Tree1, Tree2"
  (inorder Tree1 = [3] andalso inorder Tree2 = [1, 5]);
check "Tree4 postorder"
  (postorder Tree4 = ["7","a","-","5","/","a","b","+","3","exp","*"]);

(* Build search trees from scrambled keys and check the two BST properties *)
fun insert (k, btempty) = bt (k, btempty, btempty)
  | insert (k, t as bt (r, a, b)) =
      if k < r then bt (r, insert (k, a), b)
      else if k > r then bt (r, a, insert (k, b))
      else t;
fun build step = List.foldl insert btempty (map (fn i => (i * step) mod 101) (range (0, 100)));
check "inorder of a search tree is sorted (10 shapes)"
  (List.all (fn s => inorder (build s) = range (0, 100)) (range (2, 11)));
check "lookup finds every key and no others (10 shapes)"
  (List.all (fn s => List.all (fn k => lookup (build s, k) = (k >= 0 andalso k <= 100))
     (range (~5, 105))) (range (2, 11)));

finish ();
