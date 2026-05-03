{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DeriveGeneric #-}

import Asserts (assert)
import Control.DeepSeq (NFData)
import GHC.Generics (Generic)

data Graph a = Graph [a] [(a, a)]
  deriving (Eq, Show, Generic, NFData)

expectedKnightsTo8 :: [(Int, Int)]
expectedKnightsTo8 =
  [(2,7),(3,5),(5,6),(4,8),(3,6),(4,4),(6,5),(4,6),
   (5,4),(7,5),(6,3),(5,5),(4,3),(2,4),(1,6),(2,8),
   (4,7),(6,8),(8,7),(6,6),(4,5),(6,4),(5,2),(7,1),
   (8,3),(6,2),(8,1),(7,3),(8,5),(7,7),(5,8),(3,7),
   (1,8),(2,6),(3,4),(1,5),(2,3),(3,1),(1,2),(3,3),
   (1,4),(2,2),(4,1),(5,3),(7,4),(8,2),(6,1),(4,2),
   (2,1),(1,3),(2,5),(1,7),(3,8),(5,7),(7,8),(8,6),
   (6,7),(8,8),(7,6),(8,4),(7,2),(5,1),(3,2),(1,1)]

expectedClosedKnights8 :: [(Int, Int)]
expectedClosedKnights8 =
  [(1,1),(3,2),(1,3),(2,1),(3,3),(5,4),(6,6),(4,5),
   (2,6),(1,8),(3,7),(5,8),(4,6),(2,5),(4,4),(5,6),
   (6,4),(8,5),(7,7),(6,5),(5,3),(6,1),(4,2),(6,3),
   (8,2),(7,4),(5,5),(3,4),(1,5),(2,7),(4,8),(3,6),
   (1,7),(3,8),(5,7),(7,8),(8,6),(6,7),(8,8),(7,6),
   (8,4),(7,2),(5,1),(4,3),(3,5),(1,4),(2,2),(4,1),
   (6,2),(8,1),(7,3),(5,2),(7,1),(8,3),(7,5),(8,7),
   (6,8),(4,7),(2,8),(1,6),(2,4),(1,2),(3,1),(2,3)]

-- problem 90
-- Generate all solutions to the N queens problem.
queens = undefined

-- problem 91
-- Determine whether a knight can jump from one square to another on an NxN board.
jump = undefined

-- problem 91
-- Find knight's tours that end at a particular square.
knightsTo = undefined

-- problem 91
-- Find closed knight's tours on an NxN board.
closedKnights = undefined

-- problem 92
-- Find a numbering scheme satisfying Von Koch's conjecture for a tree.
vonKoch = undefined

-- problem 93
-- Insert arithmetic operators to form correct equations.
puzzle = undefined

-- problem 94
-- Generate K-regular simple graphs with N nodes.
regular = undefined

main :: IO ()
main = do
  assert "queens 8 count" (92 :: Int) (length (queens (8 :: Int) :: [[Int]]))
  assert "queens 8 first" ([[1,5,8,6,3,7,2,4]] :: [[Int]]) (take (1 :: Int) (queens (8 :: Int) :: [[Int]]))

  assert "knightsTo 8 first" ([expectedKnightsTo8] :: [[(Int, Int)]]) (take (1 :: Int) (knightsTo (8 :: Int) ((1,1) :: (Int, Int)) :: [[(Int, Int)]]))
  assert "closedKnights 8 first" ([expectedClosedKnights8] :: [[(Int, Int)]]) (take (1 :: Int) (closedKnights (8 :: Int) :: [[(Int, Int)]]))

  assert
    "vonKoch example"
    ([[6,7,8,9,3,4,10,11,5,12,2,13,14,1]] :: [[Int]])
    (take (1 :: Int) (vonKoch ([(1,6),(2,6),(3,6),(4,6),(5,6),(5,7),(5,8),(8,9),(5,10),(10,11),(11,12),(11,13),(13,14)] :: [(Int, Int)]) :: [[Int]]))

  assert
    "puzzle example"
    ([ "2 = 3-(5+7-11)"
    , "2 = 3-5-(7-11)"
    , "2 = 3-(5+7)+11"
    , "2 = 3-5-7+11"
    , "2 = (3*5+7)/11"
    , "2*(3-5) = 7-11"
    , "2-(3-(5+7)) = 11"
    , "2-(3-5-7) = 11"
    , "2-(3-5)+7 = 11"
    , "2-3+5+7 = 11"
    ] :: [String])
    (puzzle [2,3,5,7,11 :: Int])

  assert "regular 6 3 count" (2 :: Int) (length (regular (6 :: Int) (3 :: Int) :: [Graph Int]))
