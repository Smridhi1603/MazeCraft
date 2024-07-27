-- module Main where

-- main :: IO ()
-- main = putStrLn "Hello, World!"




-- module Main where

-- fib :: Int -> Int
-- fib 0 = 0
-- fib 1 = 1
-- fib n = fib (n-1) + fib (n-2)

-- main :: IO ()
-- main = print $ fib 10




-- module Main where

-- factorial :: Int -> Int
-- factorial 0 = 1
-- factorial n = n * factorial (n-1)

-- main :: IO ()
-- main = print $ factorial 5






-- module Main where

-- sumList :: [Int] -> Int
-- sumList [] = 0
-- sumList (x:xs) = x + sumList xs

-- main :: IO ()
-- main = print $ sumList [1, 2, 3, 4, 5]





-- module Main where

-- reverseList :: [a] -> [a]
-- reverseList [] = []
-- reverseList (x:xs) = reverseList xs ++ [x]

-- main :: IO ()
-- main = print $ reverseList [1, 2, 3, 4, 5]





-- module Main where

-- isPrime :: Int -> Bool
-- isPrime n = n > 1 && all (\x -> n `mod` x /= 0) [2..isqrt n]
--   where isqrt n = floor $ sqrt $ fromIntegral n

-- main :: IO ()
-- main = print $ isPrime 25
