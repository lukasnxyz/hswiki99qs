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
  assert       "myLast ints"       4   (myLast [1,2,3,4])
  assert       "myLast chars"      'z' (myLast ['x','y','z'])
  assertThrows "myLast empty list"     (myLast [])

  assert       "myLast' ints"      3   (myLast' [1,2,3])
  assertThrows "myLast' empty list"    (myLast' [])

  assert "myButLast nums"    (Just 3)   (myButLast [1,2,3,4])
  assert "myButLast letters" (Just 'y') (myButLast ['a'..'z'])

  assert "elementAt nums"   (Just 2)   (elementAt [1,2,3] 2)
  assert "elementAt string" (Just 'e') (elementAt "haskell" 5)

  assert "myLength list"   3  (myLength [123,456,789])
  assert "myLength string" 13 (myLength "Hello, world!")

  assert
    "myReverse string" "!amanap ,lanac a ,nalp a ,nam A"
    (myReverse "A man, a plan, a canal, panama!")
  assert "myReverse list"   [4,3,2,1]  (myReverse [1,2,3,4])

  assert "isPalindrome list"   False (isPalindrome [1,2,3])
  assert "isPalindrome string" True  (isPalindrome "madamimadam")
  assert "isPalindrome nums"   True  (isPalindrome [1,2,4,8,16,8,4,2,1])

  assert "flatten elem" [5] (flatten (Elem 5))
  assert
    "flatten nested"
    [1,2,3,4,5]
    (flatten (List [Elem 1, List [Elem 2, List [Elem 3, Elem 4], Elem 5]]))
  assert "flatten empty" ([] :: [Int]) (flatten (List []))

  assert "compress string" "abcade" (compress "aaaabccaadeeee")

  assert
    "pack chars"
    ["aaaa", "b", "cc", "aa", "d", "eeee"]
    (pack ['a', 'a', 'a', 'a', 'b', 'c', 'c', 'a', 'a', 'd', 'e', 'e', 'e', 'e'])

  assert
    "encode string"
    [(4,'a'),(1,'b'),(2,'c'),(2,'a'),(1,'d'),(4,'e')]
    (encode "aaaabccaadeeee")
