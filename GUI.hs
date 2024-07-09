module GUI where

import Graphics.Gloss
import Graphics.Gloss.Interface.Pure.Game
import System.Random
import MazeUtils
import Maze

-- width and height of the window
width, height :: Int
width = 800
height = 800

-- window properties
window :: Display
window = InWindow "Maze Game" (width, height) (100, 100)

-- a single unit wall of the maze
wall :: Float -> Float -> Picture
wall w h = color black (rectangleSolid w h)

-- the green dot that depicts the goal
goalPic :: Float -> Picture
goalPic r = color green (circleSolid r)

-- the red dot that depicts the player
playerPic :: Float -> Picture
playerPic r = color red (circleSolid r)
