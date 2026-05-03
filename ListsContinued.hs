import Asserts (assert)

data ListItem a = Single a | Multiple Int a
  deriving (Eq, Show)

-- problem 11
-- Modified run-length encoding.
encodeModified = undefined

-- problem 12
-- Decode a run-length encoded list.
decodeModified = undefined

-- problem 13
-- Run-length encoding of a list (direct solution).
encodeDirect = undefined

-- problem 14
-- Duplicate the elements of a list.
dupli = undefined

-- problem 15
-- Replicate the elements of a list a given number of times.
repli = undefined

-- problem 16
-- Drop every N'th element from a list.
dropEvery = undefined

-- problem 17
-- Split a list into two parts; the length of the first part is given.
split = undefined

-- problem 18
-- Extract a slice from a list.
slice = undefined

-- problem 19
-- Rotate a list N places to the left.
rotate = undefined

-- problem 20
-- Remove the K'th element from a list.
removeAt = undefined

main :: IO ()
main = do
  assert
    "encodeModified string"
    [Multiple 4 'a', Single 'b', Multiple 2 'c', Multiple 2 'a', Single 'd', Multiple 4 'e']
    (encodeModified "aaaabccaadeeee")

  assert
    "decodeModified string"
    "aaaabccaadeeee"
    (decodeModified
      [Multiple 4 'a', Single 'b', Multiple 2 'c', Multiple 2 'a', Single 'd', Multiple 4 'e'])

  assert
    "encodeDirect string"
    [Multiple 4 'a', Single 'b', Multiple 2 'c', Multiple 2 'a', Single 'd', Multiple 4 'e']
    (encodeDirect "aaaabccaadeeee")

  assert "dupli ints" [1,1,2,2,3,3] (dupli [1,2,3])

  assert "repli string" "aaabbbccc" (repli "abc" 3)

  assert "dropEvery string" "abdeghk" (dropEvery "abcdefghik" 3)

  assert "split string" ("abc", "defghik") (split "abcdefghik" 3)

  assert "slice chars" "cdefg" (slice ['a','b','c','d','e','f','g','h','i','k'] 3 7)

  assert "rotate left" "defghabc" (rotate ['a','b','c','d','e','f','g','h'] 3)
  assert "rotate right" "ghabcdef" (rotate ['a','b','c','d','e','f','g','h'] (-2))

  assert "removeAt string" ('b', "acd") (removeAt 2 "abcd")
