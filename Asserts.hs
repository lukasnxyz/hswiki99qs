-- Simply some helpers to run test more easily when implementing exercises
-- sample use:
--    assert       "myLast chars"      'z' (myLast ['x','y','z'])
--    assertThrows "myLast empty list"     (myLast [])

module Asserts (assert, assertThrows) where

import Control.Exception (try, evaluate, SomeException)
import Control.DeepSeq

green, red, reset :: String
green = "\ESC[32m"
red   = "\ESC[31m"
yellow = "\ESC[33m"
reset = "\ESC[0m"

assert :: (Eq a, Show a, NFData a) => String -> a -> a -> IO ()
assert name expected actual = do
  result <- try (evaluate (force actual))
  case result of
    Left (_ :: SomeException) ->
      putStrLn (yellow ++ "[SKIP]" ++ reset ++ " " ++ name)
    Right actual' ->
      if expected == actual'
        then putStrLn (green ++ "[PASS]" ++ reset ++ " " ++ name)
        else putStrLn (red ++ "[FAIL]" ++ reset ++ " " ++ name ++
                       " expected: " ++ show expected ++
                       " but got: " ++ show actual')

assertThrows :: (NFData a) => String -> a -> IO ()
assertThrows name expr = do
  result <- try (evaluate (force expr))
  case result of
    Left (_ :: SomeException) ->
      putStrLn (green ++ "[PASS]" ++ reset ++ " " ++ name)
    Right _ ->
      putStrLn (red ++ "[FAIL]" ++ reset ++ " " ++ name ++
                " (expected exception, got value)")
