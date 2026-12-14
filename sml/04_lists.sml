(* Lists and recursive list functions  (slides 24-35) *)

(* Slides 24-25 *)
[1, 2, 3];
[true, false, true];
[[1, 2, 3], [4, 5], [6]];
[];
nil;

(* Slides 26-27: hd and tl raise Empty on the empty list *)
hd [1, 2, 3];
hd [[1, 2], [3]];
tl [1, 2, 3];
tl [[1, 2], [3]];
hd;
tl;

(* Slide 28: cons and equality *)
5 :: [];
1 :: [2, 3];
[1, 2] :: [[3], [4, 5, 6, 7]];
[1, 2, 3] = [1, 2, 3];
[1, 2] = [2, 1];
tl [1] = [];

(* Slide 30 *)
[1, 2, 3] = 1 :: [2, 3];

(* Slides 31-32: concatenation.  @ is the built-in version. *)
fun concat (x, y) = if x = [] then y
                    else hd (x) :: concat (tl (x), y);
concat ([1, 2], [3, 4, 5]);
concat ([], [1, 2]);
concat ([1, 2], []);
[1, 2] @ [3];

(* Slide 33 *)
fun length (L) =
  if (L = nil) then 0
  else 1 + length (tl (L));
length [1, 2, 3];
length [[5], [4], [3], [2, 1]];
length [];

(* Slide 34: int list -> int list, because of the 2 * ... *)
fun doubleall (L) =
  if L = [] then []
  else (2 * hd (L)) :: doubleall (tl (L));
doubleall [1, 3, 5, 7];

(* Slide 35 *)
fun reverse (L) =
  if L = nil then nil
  else reverse (tl (L)) @ [hd (L)];
reverse [1, 2, 3];
