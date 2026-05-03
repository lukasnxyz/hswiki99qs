{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DeriveGeneric #-}

import Asserts (assert)
import Control.DeepSeq (NFData)
import GHC.Generics (Generic)

data Tree a = Node a [Tree a]
  deriving (Eq, Show, Generic, NFData)

tree1 :: Tree Char
tree1 = Node 'a' []

tree2 :: Tree Char
tree2 = Node 'a' [Node 'b' []]

tree3 :: Tree Char
tree3 = Node 'a' [Node 'b' [Node 'c' []]]

tree4 :: Tree Char
tree4 = Node 'b' [Node 'd' [], Node 'e' []]

tree5 :: Tree Char
tree5 =
  Node 'a'
    [ Node 'f' [Node 'g' []]
    , Node 'c' []
    , Node 'b' [Node 'd' [], Node 'e' []]
    ]

-- problem 70C
-- Count the nodes of a multiway tree.
nnodes = undefined

-- problem 70
-- Construct a multiway tree from a node string.
stringToTree = undefined

-- problem 70
-- Construct a node string from a multiway tree.
treeToString = undefined

-- problem 71
-- Determine internal path length of a multiway tree.
ipl = undefined

-- problem 72
-- Construct bottom-up order sequence of multiway tree nodes.
bottom_up = undefined

-- problem 73
-- Display a multiway tree using a given representation.
display = undefined

-- problem 73
-- Lisp-like multiway tree representation.
lisp = undefined

main :: IO ()
main = do
  assert "nnodes tree2" (2 :: Int) (nnodes tree2)

  assert "stringToTree example" (tree5 :: Tree Char) (stringToTree "afg^^c^bd^e^^^")

  assert "treeToString example" ("afg^^c^bd^e^^^" :: String) (treeToString tree5)

  assert "ipl tree5" (9 :: Int) (ipl tree5)
  assert "ipl tree4" (2 :: Int) (ipl tree4)

  assert "bottom_up tree5" ("gfcdeba" :: String) (bottom_up tree5)

  assert "display lisp tree1" ("a" :: String) (display lisp tree1)
  assert "display lisp tree2" ("(a b)" :: String) (display lisp tree2)
  assert "display lisp tree3" ("(a (b c))" :: String) (display lisp tree3)
  assert "display lisp tree4" ("(b d e)" :: String) (display lisp tree4)
  assert "display lisp tree5" ("(a (f g) c (b d e))" :: String) (display lisp tree5)
