import Asserts (assert)
import Data.List (nub, sort)

names :: [String]
names = ["aldo", "beat", "carla", "david", "evi", "flip", "gary", "hugo", "ida"]

-- problem 21
-- Insert an element at a given position into a list.
insertAt = undefined

-- problem 22
-- Create a list containing all integers within a given range.
range = undefined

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
  assert "insertAt char" "aXbcd" (insertAt 'X' "abcd" 2)

  assert "range ints" [4,5,6,7,8,9] (range 4 9)

  selected <- rnd_select "abcdefgh" 3
  assert "rnd_select length" 3 (length selected)
  assert "rnd_select subset" True (all (`elem` "abcdefgh") selected)
  assert "rnd_select unique" True (length (nub selected) == length selected)

  lotto <- diff_select 6 49
  assert "diff_select length" 6 (length lotto)
  assert "diff_select range" True (all (`elem` [1..49]) lotto)
  assert "diff_select unique" True (length (nub lotto) == length lotto)

  perm <- rnd_permu "abcdef"
  assert "rnd_permu chars" True (sort perm == sort "abcdef")

  assert
    "combinations string"
    [ "abc", "abd", "abe", "abf", "acd", "ace", "acf", "ade", "adf", "aef"
    , "bcd", "bce", "bcf", "bde", "bdf", "bef", "cde", "cdf", "cef", "def"
    ]
    (combinations 3 "abcdef")

  assert "group 2,3,4 count" 1260 (length (group [2,3,4] names :: [[[String]]]))
  assert
    "group 2,3,4 contains example"
    True
    ([ ["aldo", "beat"], ["carla", "david", "evi"], ["flip", "gary", "hugo", "ida"] ]
      `elem` (group [2,3,4] names :: [[[String]]]))

  assert "group 2,2,5 count" 756 (length (group [2,2,5] names :: [[[String]]]))
  assert
    "group 2,2,5 contains example"
    True
    ([ ["aldo", "beat"], ["carla", "david"], ["evi", "flip", "gary", "hugo", "ida"] ]
      `elem` (group [2,2,5] names :: [[[String]]]))

  assert
    "lsort strings"
    ["o", "de", "de", "mn", "abc", "fgh", "ijkl"]
    (lsort ["abc", "de", "fgh", "de", "ijkl", "mn", "o"])

  assert
    "lfsort strings"
    ["ijkl", "o", "abc", "fgh", "de", "de", "mn"]
    (lfsort ["abc", "de", "fgh", "de", "ijkl", "mn", "o"])
