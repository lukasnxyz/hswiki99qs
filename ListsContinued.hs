{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DeriveGeneric #-}

import Asserts (assert)
import Control.DeepSeq (NFData)
import GHC.Generics (Generic)
import Lists (pack)

data ListItem a = Single a | Multiple Int a
  deriving (Eq, Show, Generic, NFData)

-- problem 11
-- Modified run-length encoding.
encodeModified :: [Char] -> [ListItem Char]
encodeModified = map hl . pack
  where
    hl :: String -> ListItem Char
    hl [x]      = Single x
    hl xs@(x:_) = Multiple (length xs) x
    hl []       = error "encodeModified: pack returned an empty group"
-- xs@(x:_) is an 'as-pattern' and in this case means:
--  match a non-empty list, call the whole list 'xs' and call
--    the first element 'x', ignore the rest of the list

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
    ([Multiple 4 'a', Single 'b', Multiple 2 'c', Multiple 2 'a', Single 'd', Multiple 4 'e'] :: [ListItem Char])
    (encodeModified "aaaabccaadeeee")

  assert
    "decodeModified string"
    ("aaaabccaadeeee" :: String)
    (decodeModified
      ([Multiple 4 'a', Single 'b', Multiple 2 'c', Multiple 2 'a', Single 'd', Multiple 4 'e'] :: [ListItem Char]))

  assert
    "encodeDirect string"
    ([Multiple 4 'a', Single 'b', Multiple 2 'c', Multiple 2 'a', Single 'd', Multiple 4 'e'] :: [ListItem Char])
    (encodeDirect "aaaabccaadeeee")

  assert "dupli ints" ([1,1,2,2,3,3] :: [Int]) (dupli [1,2,3 :: Int])

  assert "repli string" ("aaabbbccc" :: String) (repli "abc" (3 :: Int))

  assert "dropEvery string" ("abdeghk" :: String) (dropEvery "abcdefghik" (3 :: Int))

  assert "split string" (("abc", "defghik") :: (String, String)) (split "abcdefghik" (3 :: Int))

  assert "slice chars" ("cdefg" :: String) (slice ['a','b','c','d','e','f','g','h','i','k'] (3 :: Int) (7 :: Int))

  assert "rotate left" ("defghabc" :: String) (rotate ['a','b','c','d','e','f','g','h'] (3 :: Int))
  assert "rotate right" ("ghabcdef" :: String) (rotate ['a','b','c','d','e','f','g','h'] ((-2) :: Int))

  assert "removeAt string" (('b', "acd") :: (Char, String)) (removeAt (2 :: Int) "abcd")
