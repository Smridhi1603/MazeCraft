---MazeUtils.hs

module MazeUtils where

import Data.HashSet
import System.Random

getPairFromTriplet :: (a, b, c) -> (a, b)
getPairFromTriplet (r, c, _) = (r, c)

-- getting first element in a triplet
get1st :: (a, b, c) -> a
get1st (x,_,_) = x

-- getting second element in a triplet
get2nd :: (a, b, c) -> b
get2nd (_,x,_) = x

-- getting third element in a triplet
get3rd :: (a, b, c) -> c
get3rd (_, _, x) = x

