-- Simply some helpers to run test more easily when implementing exercises
-- sample use:
--    assert       "myLast chars"      'z' (myLast ['x','y','z'])
--    assertThrows "myLast empty list"     (myLast [])

module Asserts (assert, assertThrows) where

import Control.Exception (try, evaluate, SomeException)

green, red, reset :: String
green = "\ESC[32m"
red   = "\ESC[31m"
reset = "\ESC[0m"

assert :: (Eq a, Show a) => String -> a -> a -> IO ()
assert name expected actual =
  if expected == actual
    then putStrLn (green ++ "[PASS]" ++ reset ++ " " ++ name)
    else putStrLn (red ++ "[FAIL]" ++ reset ++ " " ++ name ++
                   " expected: " ++ show expected ++
                   " but got: " ++ show actual)

assertThrows :: String -> a -> IO ()
assertThrows name expr = do
  result <- try (evaluate expr)
  case result of
    Left (_ :: SomeException) ->
      putStrLn (green ++ "[PASS]" ++ reset ++ " " ++ name)
    Right _ ->
      putStrLn (red ++ "[FAIL]" ++ reset ++ " " ++ name ++
                " (expected exception, got value)")
