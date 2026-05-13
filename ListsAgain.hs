import Asserts (assert)
import Data.List (nub, sort)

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
rnd_select = undefined

-- problem 24
-- Lotto: Draw N different random numbers from the set 1..M.
diff_select = undefined

-- problem 25
-- Generate a random permutation of the elements of a list.
rnd_permu = undefined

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

  selected <- rnd_select "abcdefgh" (3 :: Int)
  assert "rnd_select length" (3 :: Int) (length selected)
  assert "rnd_select subset" (True :: Bool) (all (`elem` "abcdefgh") selected)
  assert "rnd_select unique" (True :: Bool) (length (nub selected) == length selected)

  lotto <- diff_select (6 :: Int) (49 :: Int)
  assert "diff_select length" (6 :: Int) (length lotto)
  assert "diff_select range" (True :: Bool) (all (`elem` ([1..49] :: [Int])) lotto)
  assert "diff_select unique" (True :: Bool) (length (nub lotto) == length lotto)

  perm <- rnd_permu "abcdef"
  assert "rnd_permu chars" (True :: Bool) (sort perm == sort "abcdef")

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
