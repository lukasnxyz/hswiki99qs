{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DeriveGeneric #-}

import Asserts (assert)
import Control.DeepSeq (NFData)
import GHC.Generics (Generic)

data Tree a = Empty | Branch a (Tree a) (Tree a)
  deriving (Eq, Show, Generic, NFData)

leaf :: a -> Tree a
leaf x = Branch x Empty Empty

tree4 :: Tree Int
tree4 = Branch 1 (Branch 2 Empty (Branch 4 Empty Empty)) (Branch 2 Empty Empty)

tree64 :: Tree Char
tree64 =
  Branch 'n'
    (Branch 'k'
      (Branch 'c'
        (Branch 'a' Empty Empty)
        (Branch 'h'
          (Branch 'g'
            (Branch 'e' Empty Empty)
            Empty)
          Empty))
      (Branch 'm' Empty Empty))
    (Branch 'u'
      (Branch 'p'
        Empty
        (Branch 's'
          (Branch 'q' Empty Empty)
          Empty))
      Empty)

tree65 :: Tree Char
tree65 =
  Branch 'n'
    (Branch 'k'
      (Branch 'c'
        (Branch 'a' Empty Empty)
        (Branch 'e'
          (Branch 'd' Empty Empty)
          (Branch 'g' Empty Empty)))
      (Branch 'm' Empty Empty))
    (Branch 'u'
      (Branch 'p'
        Empty
        (Branch 'q' Empty Empty))
      Empty)

tree67 :: Tree Char
tree67 =
  Branch 'a'
    (Branch 'b' (Branch 'd' Empty Empty) (Branch 'e' Empty Empty))
    (Branch 'c' Empty (Branch 'f' (Branch 'g' Empty Empty) Empty))

rootValue :: Tree a -> Maybe a
rootValue Empty = Nothing
rootValue (Branch x _ _) = Just x

-- problem 61
-- Count the leaves of a binary tree.
countLeaves = undefined

-- problem 61A
-- Collect the leaves of a binary tree in a list.
leaves = undefined

-- problem 62
-- Collect the internal nodes of a binary tree in a list.
internals = undefined

-- problem 62B
-- Collect the nodes at a given level in a list.
atLevel = undefined

-- problem 63
-- Construct a complete binary tree.
completeBinaryTree = undefined

-- problem 63
-- Check whether a tree is a complete binary tree.
isCompleteBinaryTree = undefined

-- problem 64
-- Layout algorithm for displaying trees.
layout = undefined

-- problem 65
-- Layout algorithm for displaying trees (part 2).
layout65 = undefined

-- problem 66
-- Layout algorithm for displaying trees (part 3).
layout66 = undefined

-- problem 67A
-- Convert a binary tree to its string representation.
treeToString = undefined

-- problem 67A
-- Convert a string representation to a binary tree.
stringToTree = undefined

-- problem 68
-- Construct the preorder sequence of a binary tree.
treeToPreorder = undefined

-- problem 68
-- Construct the inorder sequence of a binary tree.
treeToInorder = undefined

-- problem 68
-- Construct a binary tree from preorder and inorder sequences.
preInTree = undefined

-- problem 69
-- Convert a dotstring to a binary tree.
ds2tree = undefined

-- problem 69
-- Convert a binary tree to a dotstring.
tree2ds = undefined

main :: IO ()
main = do
  assert "countLeaves tree4" (2 :: Int) (countLeaves tree4)

  assert "leaves tree4" ([4,2] :: [Int]) (leaves tree4)

  assert "internals tree4" ([1,2] :: [Int]) (internals tree4)

  assert "atLevel tree4 2" ([2,2] :: [Int]) (atLevel tree4 (2 :: Int))

  assert
    "completeBinaryTree 4"
    (Branch 'x' (Branch 'x' (Branch 'x' Empty Empty) Empty) (Branch 'x' Empty Empty) :: Tree Char)
    (completeBinaryTree (4 :: Int))

  assert
    "isCompleteBinaryTree example"
    (True :: Bool)
    (isCompleteBinaryTree (Branch 'x' (Branch 'x' Empty Empty) (Branch 'x' Empty Empty)))

  assert "layout tree64 root" (Just ('n', (8,1)) :: Maybe (Char, (Int, Int))) (rootValue (layout tree64))
  assert "layout65 tree65 root" (Just ('n', (15,1)) :: Maybe (Char, (Int, Int))) (rootValue (layout65 tree65))
  assert "layout66 tree65 root" (Just ('n', (5,1)) :: Maybe (Char, (Int, Int))) (rootValue (layout66 tree65))

  assert
    "stringToTree example"
    (Just (Branch 'x' (Branch 'y' Empty Empty) (Branch 'a' Empty (Branch 'b' Empty Empty))) :: Maybe (Tree Char))
    (stringToTree "x(y,a(,b))")

  assert "treeToString example" ("x(y,a(,b))" :: String) (treeToString (Branch 'x' (Branch 'y' Empty Empty) (Branch 'a' Empty (Branch 'b' Empty Empty))))

  let Just t = (stringToTree "a(b(d,e),c(,f(g,)))" :: Maybe (Tree Char))
      po = treeToPreorder t
      io = treeToInorder t

  assert "preInTree example" (Just t :: Maybe (Tree Char)) (preInTree po io)

  assert "ds2tree example" ((tree67, "") :: (Tree Char, String)) (ds2tree "abd..e..c.fg...")

  assert
    "tree2ds example"
    ("xy..z0..." :: String)
    (tree2ds (Branch 'x' (Branch 'y' Empty Empty) (Branch 'z' (Branch '0' Empty Empty) Empty)))
