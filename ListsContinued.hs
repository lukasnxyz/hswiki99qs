{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DeriveGeneric #-}

module ListsContinued where

import Asserts (assert)
import Control.DeepSeq (NFData)
import GHC.Generics (Generic)
import Lists (pack)
import Data.Function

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
decodeModified :: [ListItem Char] -> String
decodeModified [] = []
decodeModified (x:xs) =
  case x of
    Single v     -> v : decodeModified xs
    Multiple n v -> (replicate n v) ++ decodeModified xs

-- problem 13
-- Run-length encoding of a list (direct solution).
-- "aadeeee"
-- helper 'a' (helper 'a' (helper 'd' (helper 'e' (helper 'e' (helper 'e' (helper 'e' []))))))
-- helper 'a' (helper 'a' (helper 'd' (helper 'e' (helper 'e' (helper 'e' [(1, 'e')]))))) -> first pattern matched
-- helper 'a' (helper 'a' (helper 'd' (helper 'e' (helper 'e' [(1+1, 'e')])))) -> second pattern matched
-- ...
-- helper 'a' (helper 'a' (helper 'd' [(4, 'e')]))
-- helper 'a' (helper 'a' [(1,'d'), (4, 'e')])
-- helper 'a' [(1,'a'), (1,'d'), (4, 'e')]
-- [(2,'a'), (1,'d'), (4, 'e')]
encode' :: Eq a => [a] -> [(Int, a)]
encode' = foldr helper []
  where
    helper :: Eq a => a -> [(Int, a)] -> [(Int, a)]
    helper x [] = [(1,x)]
    helper x (y@(a,b):ys)       -- we call (1,'e') y here and have that be the first element
      | x == b    = (1+a,x):ys  --  and then the rest are ys, if the curr char is equal to 'e',
      | otherwise = (1,x):y:ys  --  (1+1,'e'):ys

encodeDirect :: Eq a => [a] -> [ListItem a]
encodeDirect = map encodeHelper . encode'
  where
    encodeHelper :: (Int, a) -> ListItem a
    encodeHelper (1,v) = Single v
    encodeHelper (n,v) = Multiple n v

-- problem 14
-- Duplicate the elements of a list.
dupli :: [a] -> [a]
dupli = concatMap $ replicate 2

-- problem 15
-- Replicate the elements of a list a given number of times.
-- ghci> :t (concatMap . replicate)
-- (concatMap . replicate) :: Foldable t => Int -> t b -> [b]
-- ghci> :t flip (concatMap . replicate)
-- flip (concatMap . replicate) :: Foldable t => t b -> Int -> [b]
repli :: [a] -> Int -> [a]
repli = flip (concatMap . replicate)

-- problem 16
-- Drop every N'th element from a list.
dropEvery :: [a] -> Int -> [a]

--dropEvery xs n = go 1 xs
--  where
--    go :: Int -> [a] -> [a]
--    go _ []     = []
--    go i (y:ys) | i == n    = go 1 ys
--                | otherwise = y : go (i+1) ys

dropEvery xs n = snd $ unzip $ filter (\(i,_) -> i `mod` n /= 0) (zip [1..] xs)

--dropEvery xs n =
--  zip [1..] xs
--  & filter (\(i,_) -> i `mod` n /= 0)
--  & unzip
--  & snd

-- problem 17
-- Split a list into two parts; the length of the first part is given.
split :: [a] -> Int -> ([a], [a])
split xs n = (take n xs, drop n xs)

-- problem 18
-- Extract a slice from a list.
slice :: [a] -> Int -> Int -> [a]
slice xs s e = take (e-s+1) $ drop (s-1) xs

-- problem 19
-- Rotate a list N places to the left.
rotate :: [a] -> Int -> [a]
rotate [] _ = []
rotate xs n = (drop n' xs) ++ (take n' xs)
  where
    len = length xs
    n' = n `mod` len

-- problem 20
-- Remove the K'th element from a list.
removeAt :: Int -> [a] -> (a, [a])
removeAt n xs = (element, front ++ back)
  where (front, element:back) = splitAt (n-1) xs
--removeAt n xs =
--  (
--    xs !! (n-1),
--    zip [1..] xs
--    & filter (\(i,_) -> i /= n)
--    & unzip
--    & snd
--  )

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
