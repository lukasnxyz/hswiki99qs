import Asserts (assert)
import Data.List (nub, sort)
import System.Random (randomRIO)
import ListsContinued (removeAt)
import Control.Monad (replicateM)

names :: [String]
names = ["aldo", "beat", "carla", "david", "evi", "flip", "gary", "hugo", "ida"]

-- problem 21
-- Insert an element at a given position into a list.
insertAt :: a -> [a] -> Int -> [a]
insertAt x xs i = h ++ x:t
  where (h, t) = splitAt (i-1) xs

-- problem 22
-- Create a list containing all integers within a given range.
range :: Int -> Int -> [Int]
range s e = [s..e]

-- problem 23
-- Extract a given number of randomly selected elements from a list.
rndSelect :: [a] -> Int -> IO [a]
rndSelect l n
  | n <= 0       = pure []
  | n > length l = pure []
  | otherwise    = do
    i <- randomRIO (0, length l - 1)
    let (x, l') = removeAt i l
    rest <- rndSelect l' (n-1)
    pure (x : rest)

-- problem 24
-- Lotto: Draw N different random numbers from the set 1..M.
diffSelect :: Int -> Int -> IO [Int]
diffSelect n m = replicateM n (randomRIO (0,m))

-- problem 25
-- Generate a random permutation of the elements of a list.
rndPermu :: String -> IO String
rndPermu [] = return []
rndPermu l  = do
  let n = (length l) - 1
  i <- randomRIO (0, n)
  let (front, element:back) = splitAt i l
  rest <- rndPermu (front ++ back)
  return (element : rest)

-- list in, take a random index output

-- problem 26
-- Generate combinations of K distinct objects chosen from the N elements of a list.
combinations = undefined

-- problem 27
-- Group the elements of a set into disjoint subsets.
group = undefined

-- problem 28
-- Sort a list of lists according to length of sublists.
lsort = undefined

-- problem 28
-- Sort a list of lists according to length frequency.
lfsort = undefined

main :: IO ()
main = do
  assert "insertAt char" ("aXbcd" :: String) (insertAt 'X' "abcd" (2 :: Int))

  assert "range ints" ([4,5,6,7,8,9] :: [Int]) (range (4 :: Int) (9 :: Int))

  selected <- rndSelect "abcdefgh" (3 :: Int)
  assert "rndSelect length" (3 :: Int) (length selected)
  assert "rndSelect subset" (True :: Bool) (all (`elem` "abcdefgh") selected)
  assert "rndSelect unique" (True :: Bool) (length (nub selected) == length selected)

  lotto <- diffSelect (6 :: Int) (49 :: Int)
  assert "diffSelect length" (6 :: Int) (length lotto)
  assert "diffSelect range" (True :: Bool) (all (`elem` ([1..49] :: [Int])) lotto)
  assert "diffSelect unique" (True :: Bool) (length (nub lotto) == length lotto)

  perm <- rndPermu "abcdef"
  assert "rndPermu chars" (True :: Bool) (sort perm == sort "abcdef")

  assert
    "combinations string"
    ([ "abc", "abd", "abe", "abf", "acd", "ace", "acf", "ade", "adf", "aef"
    , "bcd", "bce", "bcf", "bde", "bdf", "bef", "cde", "cdf", "cef", "def"
    ] :: [String])
    (combinations (3 :: Int) "abcdef")

  assert "group 2,3,4 count" (1260 :: Int) (length (group ([2,3,4] :: [Int]) names :: [[[String]]]))
  assert
    "group 2,3,4 contains example"
    (True :: Bool)
    ([ ["aldo", "beat"], ["carla", "david", "evi"], ["flip", "gary", "hugo", "ida"] ]
      `elem` (group ([2,3,4] :: [Int]) names :: [[[String]]]))

  assert "group 2,2,5 count" (756 :: Int) (length (group ([2,2,5] :: [Int]) names :: [[[String]]]))
  assert
    "group 2,2,5 contains example"
    (True :: Bool)
    ([ ["aldo", "beat"], ["carla", "david"], ["evi", "flip", "gary", "hugo", "ida"] ]
      `elem` (group ([2,2,5] :: [Int]) names :: [[[String]]]))

  assert
    "lsort strings"
    (["o", "de", "de", "mn", "abc", "fgh", "ijkl"] :: [String])
    (lsort ["abc", "de", "fgh", "de", "ijkl", "mn", "o"])

  assert
    "lfsort strings"
    (["ijkl", "o", "abc", "fgh", "de", "de", "mn"] :: [String])
    (lfsort ["abc", "de", "fgh", "de", "ijkl", "mn", "o"])
