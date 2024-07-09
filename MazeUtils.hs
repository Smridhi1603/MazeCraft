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

createEmptySet :: HashSet a
createEmptySet = empty

-- Easier to write function to convert Int -> Num
num :: (Integral a, Num b) => a -> b
num = fromIntegral

-- Function to convert pair to ints to pair of Nums
pairIntToNum :: (Num b1, Num b2) => (Int, Int) -> (b1, b2)
pairIntToNum (x, y) = (num x, num y)

-- Given a random number generator
-- create a pair of random numbers
-- and return a triple having the next random number generator
-- as the third element
getRandomNumPair :: StdGen -> (Int, Int, StdGen)
getRandomNumPair generator = (firstRand, secondRand, nextGen)
   where firstGen = next generator
         firstRand = fst firstGen
         secondGen = next $ snd firstGen
         secondRand = fst secondGen
         nextGen = snd secondGen
