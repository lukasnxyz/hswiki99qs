import Asserts (assert, assertThrows)
import Data.List (foldl')

-- problem 1
myLast :: [a] -> a
myLast [] = error "Empty list"
myLast [x] = x
myLast (_ : xs) = myLast xs

myLast' :: [a] -> a
--myLast' = head . reverse
myLast' = last

-- problem 2
myButLast :: [a] -> Maybe a
myButLast []       = Nothing
myButLast [_]      = Nothing
myButLast [x, _]   = Just x
myButLast (_:xs)   = myButLast xs

-- problem 3
elementAt :: [a] -> Int -> Maybe a
elementAt [] _     = Nothing
elementAt (x:_) 1  = Just x
elementAt (_:xs) i
  | i > 1     = elementAt xs (i-1)
  | otherwise = Nothing

-- problem 4
--myLength :: [a] -> Int
--myLength [] = 0
--myLength (_ : xs) = 1 + myLength xs

myLength :: [a] -> Int
myLength = foldl' (\n _ -> n + 1) 0

-- problem 5
--myReverse :: [a] -> [a]
--myReverse []     = []
--myReverse (x:xs) = myReverse xs ++ [x]

-- flip :: (a -> b -> c) -> b -> a -> c
-- foldl f z [x1, x2, x3]
--  = f (f (f z x1) x2) x3
-- same as (\xs x -> x : xs) a lambda with 2
--    params, just flips the params
myReverse :: [a] -> [a]
myReverse = foldl (flip (:)) []

-- problem 6
isPalindrome = undefined

-- problem 7
data NestedList a = Elem a | List [NestedList a]
  deriving (Eq, Show)

flatten = undefined

-- problem 8
compress = undefined

-- problem 9
pack = undefined

-- problem 10
encode = undefined

main :: IO ()
main = do
  assert       "myLast ints"       (4 :: Int)   (myLast [1,2,3,4 :: Int])
  assert       "myLast chars"      ('z' :: Char) (myLast ['x','y','z'])
  assertThrows "myLast empty list"     (myLast ([] :: [Int]))

  assert       "myLast' ints"      (3 :: Int)   (myLast' [1,2,3 :: Int])
  assertThrows "myLast' empty list"    (myLast' ([] :: [Int]))

  assert "myButLast nums"    (Just 3 :: Maybe Int)   (myButLast [1,2,3,4 :: Int])
  assert "myButLast letters" (Just 'y' :: Maybe Char) (myButLast ['a'..'z'])

  assert "elementAt nums"   (Just 2 :: Maybe Int)   (elementAt [1,2,3 :: Int] 2)
  assert "elementAt string" (Just 'e' :: Maybe Char) (elementAt "haskell" 5)

  assert "myLength list"   (3 :: Int)  (myLength [123,456,789 :: Int])
  assert "myLength string" (13 :: Int) (myLength "Hello, world!")

  assert
    "myReverse string" ("!amanap ,lanac a ,nalp a ,nam A" :: String)
    (myReverse "A man, a plan, a canal, panama!")
  assert "myReverse list"   ([4,3,2,1] :: [Int])  (myReverse [1,2,3,4 :: Int])

  assert "isPalindrome list"   (False :: Bool) (isPalindrome [1,2,3 :: Int])
  assert "isPalindrome string" (True :: Bool)  (isPalindrome "madamimadam")
  assert "isPalindrome nums"   (True :: Bool)  (isPalindrome [1,2,4,8,16,8,4,2,1 :: Int])

  assert "flatten elem" ([5] :: [Int]) (flatten (Elem (5 :: Int)))
  assert
    "flatten nested"
    ([1,2,3,4,5] :: [Int])
    (flatten (List [Elem (1 :: Int), List [Elem 2, List [Elem 3, Elem 4], Elem 5]]))
  assert "flatten empty" ([] :: [Int]) (flatten (List []))

  assert "compress string" ("abcade" :: String) (compress "aaaabccaadeeee")

  assert
    "pack chars"
    (["aaaa", "b", "cc", "aa", "d", "eeee"] :: [String])
    (pack ['a', 'a', 'a', 'a', 'b', 'c', 'c', 'a', 'a', 'd', 'e', 'e', 'e', 'e'])

  assert
    "encode string"
    ([(4,'a'),(1,'b'),(2,'c'),(2,'a'),(1,'d'),(4,'e')] :: [(Int, Char)])
    (encode "aaaabccaadeeee")
