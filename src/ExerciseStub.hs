module ExerciseStub (Unimplemented, undefined) where

import Control.Exception (Exception, throw)
import Prelude hiding (undefined)

data Unimplemented = Unimplemented deriving (Show)

instance Exception Unimplemented

undefined :: a
undefined = throw Unimplemented
