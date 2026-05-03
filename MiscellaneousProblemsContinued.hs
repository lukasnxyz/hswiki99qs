{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DeriveGeneric #-}

import Asserts (assert)
import Control.DeepSeq (NFData)
import GHC.Generics (Generic)

type Coord = (Int, Int)

data Site = Site { siteCoords :: [Coord], siteLen :: Int }
  deriving (Eq, Show, Generic, NFData)

data Crossword = Crossword { cwWords :: [String], cwSites :: [Site] }
  deriving (Eq, Show, Generic, NFData)

sudokuProblem :: [[Int]]
sudokuProblem =
  [ [0,0,4,8,0,0,0,1,7]
  , [6,7,0,9,0,0,0,0,0]
  , [5,0,8,0,3,0,0,0,4]
  , [3,0,0,7,4,0,1,0,0]
  , [0,6,9,0,0,0,7,8,0]
  , [0,0,1,0,6,9,0,0,5]
  , [1,0,0,0,8,0,3,0,6]
  , [0,0,0,0,0,6,0,9,1]
  , [2,4,0,0,0,1,5,0,0]
  ]

sudokuSolution :: [[Int]]
sudokuSolution =
  [ [9,3,4,8,2,5,6,1,7]
  , [6,7,2,9,1,4,8,5,3]
  , [5,1,8,6,3,7,9,2,4]
  , [3,2,5,7,4,8,1,6,9]
  , [4,6,9,1,5,3,7,8,2]
  , [7,8,1,2,6,9,4,3,5]
  , [1,9,7,5,8,2,3,4,6]
  , [8,5,3,4,7,6,2,9,1]
  , [2,4,6,3,9,1,5,7,8]
  ]

nonogramRows :: [[Int]]
nonogramRows = [[3],[2,1],[3,2],[2,2],[6],[1,5],[6],[1],[2]]

nonogramCols :: [[Int]]
nonogramCols = [[1,2],[3,1],[1,5],[7,1],[5],[3],[4],[3]]

nonogramSolution :: String
nonogramSolution = unlines
  [ "|_|X|X|X|_|_|_|_| 3"
  , "|X|X|_|X|_|_|_|_| 2 1"
  , "|_|X|X|X|_|_|X|X| 3 2"
  , "|_|_|X|X|_|_|X|X| 2 2"
  , "|_|_|X|X|X|X|X|X| 6"
  , "|X|_|X|X|X|X|X|_| 1 5"
  , "|X|X|X|X|X|X|_|_| 6"
  , "|_|_|_|_|X|_|_|_| 1"
  , "|_|_|_|X|X|_|_|_| 2"
  , " 1 3 1 7 5 3 4 3"
  , " 2 1 5 1"
  ]

crosswordInput :: String
crosswordInput = "ALPHA\nARES\nPOPPY\n\n  .  \n  .  \n.....\n  . .\n  . .\n    .\n"

crosswordSolution :: [[((Int, Int), Char)]]
crosswordSolution =
  [[((3,1),'A'),((3,2),'L'),((3,3),'P'),((3,4),'H'),((3,5),'A'),
    ((1,3),'P'),((2,3),'O'),((3,3),'P'),((4,3),'P'),((5,3),'Y'),
    ((3,5),'A'),((4,5),'R'),((5,5),'E'),((6,5),'S')]]

-- problem 95
-- Write non-negative integers in full English number words.
fullWords = undefined

-- problem 96
-- Check whether a string is a legal identifier.
identifier = undefined

-- problem 97
-- Solve a Sudoku puzzle.
sudoku = undefined

-- problem 98
-- Solve a nonogram puzzle.
nonogram = undefined

-- problem 99
-- Solve a crossword puzzle.
solve = undefined

-- problem 99
-- Read a crossword puzzle description.
readCrossword = undefined

main :: IO ()
main = do
  assert "fullWords 175" ("one-seven-five" :: String) (fullWords (175 :: Int))

  assert "identifier valid" (True :: Bool) (identifier "this-is-a-long-identifier")
  assert "identifier trailing hyphen" (False :: Bool) (identifier "this-ends-in-")
  assert "identifier double hyphen" (False :: Bool) (identifier "two--hyphens")

  assert "sudoku example" (sudokuSolution :: [[Int]]) (sudoku sudokuProblem)

  assert "nonogram example" (nonogramSolution :: String) (nonogram nonogramRows nonogramCols)

  assert "crossword example" (crosswordSolution :: [[((Int, Int), Char)]]) (solve (readCrossword crosswordInput))
