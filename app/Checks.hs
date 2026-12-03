module Checks (Exercise, awaitingType, exercise, equal, equalIO, runExercises) where

import Control.Exception
  (SomeAsyncException, SomeException, displayException, evaluate, fromException, tryJust)
import Data.Maybe (isJust)
import ExerciseStub (Unimplemented)
import System.Environment (lookupEnv)
import System.Exit (exitFailure)
import System.IO (hIsTerminalDevice, stdout)
import System.Timeout (timeout)

data Outcome = Missing | Correct | Incorrect deriving (Eq)
data Exercise = AwaitingType | Exercise String (IO (Either Problem ())) [Check]
data Check = Check String (IO (Maybe String))
data Problem = TimedOut | Threw SomeException

awaitingType :: Exercise
awaitingType = AwaitingType

exercise :: String -> a -> (a -> [Check]) -> Exercise
exercise name implementation cases =
  Exercise name (attempt (evaluate implementation >> pure ())) (cases implementation)

equal :: (Eq a, Show a) => String -> a -> a -> Check
equal label expected actual = equalIO label expected (pure actual)

equalIO :: (Eq a, Show a) => String -> a -> IO a -> Check
equalIO label expected action = Check label $ do
  actual <- action
  if expected == actual
    then pure Nothing
    else do
      let message = "expected " ++ preview expected ++ ", got " ++ preview actual
      _ <- evaluate (length message)
      pure (Just message)
  where
    preview = take 240 . show

attempt :: IO a -> IO (Either Problem a)
attempt action = do
  result <- tryJust synchronous (timeout (5 * 1000000) action)
  pure $ case result of
    Left exception -> Left (Threw exception)
    Right Nothing -> Left TimedOut
    Right (Just value) -> Right value
  where
    synchronous exception
      | isJust (fromException exception :: Maybe SomeAsyncException) = Nothing
      | otherwise = Just exception

describe :: Problem -> String
describe TimedOut = "timed out after 5 seconds"
describe (Threw exception) = case fromException exception :: Maybe Unimplemented of
  Just _ -> "evaluated an undefined expression"
  Nothing -> take 240 (takeWhile (/= '\n') (displayException exception))

runExercise :: Bool -> Exercise -> IO Outcome
runExercise _ AwaitingType = pure Missing
runExercise useColor (Exercise name probe checks) = do
  started <- probe
  case started of
    Left (Threw exception)
      | isJust (fromException exception :: Maybe Unimplemented) -> pure Missing
    Left problem -> failExercise (describe problem)
    Right () -> runChecks checks
  where
    runChecks [] = pure Correct
    runChecks (Check label action : rest) = do
      result <- attempt action
      case result of
        Left problem -> failExercise (label ++ " — " ++ describe problem)
        Right (Just mismatch) -> failExercise (label ++ " — " ++ mismatch)
        Right Nothing -> runChecks rest

    failExercise message = do
      putStrLn (paint useColor "31" "FAIL" ++ " " ++ name ++ " — " ++ message)
      pure Incorrect

runExercises :: [Exercise] -> IO ()
runExercises exercises = do
  terminal <- hIsTerminalDevice stdout
  noColor <- lookupEnv "NO_COLOR"
  let useColor = terminal && noColor == Nothing
  outcomes <- mapM (runExercise useColor) exercises
  let count outcome = show (length (filter (== outcome) outcomes))
      summary color label outcome = putStrLn (paint useColor color (label ++ ": " ++ count outcome))
  summary "33" "Not yet implemented" Missing
  summary "32" "Correctly implemented" Correct
  summary "31" "Incorrectly implemented" Incorrect
  if Incorrect `elem` outcomes then exitFailure else pure ()

paint :: Bool -> String -> String -> String
paint True color message = "\ESC[" ++ color ++ "m" ++ message ++ "\ESC[0m"
paint False _ message = message
