{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DeriveGeneric #-}

import Asserts (assert)
import Control.DeepSeq (NFData)
import GHC.Generics (Generic)

data Tree a = Empty | Branch a (Tree a) (Tree a)
  deriving (Eq, Show, Generic, NFData)

leaf :: a -> Tree a
leaf x = Branch x Empty Empty

tree1 :: Tree Char
tree1 =
  Branch 'a'
    (Branch 'b' (Branch 'd' Empty Empty) (Branch 'e' Empty Empty))
    (Branch 'c' Empty (Branch 'f' (Branch 'g' Empty Empty) Empty))

tree1' :: Tree Char
tree1' =
  Branch 'a'
    (Branch 'b' (leaf 'd') (leaf 'e'))
    (Branch 'c' Empty (Branch 'f' (leaf 'g') Empty))

tree2 :: Tree Char
tree2 = Branch 'a' Empty Empty

tree3 :: Tree Char
tree3 = Empty

tree4 :: Tree Int
tree4 = Branch 1 (Branch 2 Empty (Branch 4 Empty Empty)) (Branch 2 Empty Empty)

-- problem 55
-- Construct completely balanced binary trees.
cbalTree = undefined

-- problem 56
-- Symmetric binary trees.
symmetric = undefined

-- problem 57
-- Binary search trees.
construct = undefined

-- problem 58
-- Generate-and-test symmetric completely balanced binary trees.
symCbalTrees = undefined

-- problem 59
-- Construct height-balanced binary trees.
hbalTree = undefined

-- problem 60
-- Compute the minimum number of nodes in a height-balanced binary tree of a given height.
minNodes = undefined

-- problem 60
-- Compute the maximum height of a height-balanced binary tree with a given number of nodes.
maxHeight = undefined

-- problem 60
-- Construct height-balanced binary trees with a given number of nodes.
hbalTreeNodes = undefined

main :: IO ()
main = do
  assert
    "cbalTree 4"
    ([ Branch 'x' (Branch 'x' Empty Empty) (Branch 'x' Empty (Branch 'x' Empty Empty))
    , Branch 'x' (Branch 'x' Empty Empty) (Branch 'x' (Branch 'x' Empty Empty) Empty)
    , Branch 'x' (Branch 'x' Empty (Branch 'x' Empty Empty)) (Branch 'x' Empty Empty)
    , Branch 'x' (Branch 'x' (Branch 'x' Empty Empty) Empty) (Branch 'x' Empty Empty)
    ] :: [Tree Char])
    (cbalTree (4 :: Int))

  assert "symmetric false" (False :: Bool) (symmetric (Branch 'x' (Branch 'x' Empty Empty) Empty))
  assert "symmetric true" (True :: Bool) (symmetric (Branch 'x' (Branch 'x' Empty Empty) (Branch 'x' Empty Empty)))

  assert
    "construct ints"
    (Branch 3 (Branch 2 (Branch 1 Empty Empty) Empty) (Branch 5 Empty (Branch 7 Empty Empty)) :: Tree Int)
    (construct [3,2,5,7,1 :: Int])

  assert "construct symmetric 1" (True :: Bool) (symmetric . construct $ [5,3,18,1,4,12,21 :: Int])
  assert "construct symmetric 2" (True :: Bool) (symmetric . construct $ [3,2,5,7,1 :: Int])

  assert
    "symCbalTrees 5"
    ([ Branch 'x' (Branch 'x' Empty (Branch 'x' Empty Empty)) (Branch 'x' (Branch 'x' Empty Empty) Empty)
    , Branch 'x' (Branch 'x' (Branch 'x' Empty Empty) Empty) (Branch 'x' Empty (Branch 'x' Empty Empty))
    ] :: [Tree Char])
    (symCbalTrees (5 :: Int))

  assert
    "take 4 hbalTree"
    ([ Branch 'x' (Branch 'x' Empty Empty) (Branch 'x' Empty (Branch 'x' Empty Empty))
    , Branch 'x' (Branch 'x' Empty Empty) (Branch 'x' (Branch 'x' Empty Empty) Empty)
    , Branch 'x' (Branch 'x' Empty Empty) (Branch 'x' (Branch 'x' Empty Empty) (Branch 'x' Empty Empty))
    , Branch 'x' (Branch 'x' Empty (Branch 'x' Empty Empty)) (Branch 'x' Empty Empty)
    ] :: [Tree Char])
    (take (4 :: Int) $ hbalTree 'x' (3 :: Int))

  assert "hbalTreeNodes length 15" (1553 :: Int) (length (hbalTreeNodes 'x' (15 :: Int) :: [Tree Char]))

  assert
    "hbalTreeNodes small"
    ([ [Empty]
    , [Branch 'x' Empty Empty]
    , [Branch 'x' Empty (Branch 'x' Empty Empty), Branch 'x' (Branch 'x' Empty Empty) Empty]
    , [Branch 'x' (Branch 'x' Empty Empty) (Branch 'x' Empty Empty)]
    ] :: [[Tree Char]])
    (map (hbalTreeNodes 'x') ([0..3] :: [Int]))
