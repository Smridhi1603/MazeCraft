--Initialized Maze.hs
module Maze where

import MazeUtils
import Data.HashSet
import System.Random

-- This is the main function of this module
createMaze :: Int -> StdGen -> ([(Integer, Integer, Char)], Integer, StdGen)
createMaze gridSize randomGen = (maze, gridInteger, nextGen)
   where gridInteger = num gridSize
         mazeRand = getMaze gridInteger randomGen
         maze = toList $ fst $ mazeRand
         nextGen = snd $ mazeRand
   -- putStrLn $ "Original grid wall list length: " ++ (show $ length maze)


-- Top level wrapper for running Prim's Algorithm, that can be called to get a maze
getMaze :: Integer -> StdGen -> (HashSet (Integer, Integer, Char), StdGen)
getMaze gridSize randomGen = primsAlgorithm wallList grid cellsSeen gridSize nextGenerator
   where firstRandomCellInt = modRandomNumPair  (num gridSize) $ getPairFromTriplet $ getRandomNumPair randomGen
         firstRandomCell = pairIntToNum firstRandomCellInt
         nextGenerator = get3rd $ getRandomNumPair randomGen
         cellsSeen = singleton firstRandomCell
         wallList = allCellWalls firstRandomCell
         grid = fromList $ createGrid gridSize
