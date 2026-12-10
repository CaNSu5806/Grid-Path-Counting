module GridPaths
  ( gridPaths
  , countPathsWithObstacles
  ) where

import Data.Array ((!), Array, array)

-- | On an unobstructed r x c grid, from point (0,0) to point (r-1,c-1)
-- | Calculates the number of paths traveled only by moving to the right and down.

gridPaths :: Int -> Int -> Integer
gridPaths r c
  | r <= 0 || c <= 0 = 0
  | otherwise        = last (foldl nextRow firstRow [2 .. r])
  where
    firstRow :: [Integer]
    firstRow = replicate c 1

    nextRow :: [Integer] -> Int -> [Integer]
    nextRow prevRow _ = scanl1 (+) prevRow
    
-- | True = Passable, False = Obstructed. Calculates the number of paths on a 2D grid.

countPathsWithObstacles :: [[Bool]] -> Integer
countPathsWithObstacles grid
  | null grid || null (head grid) = 0
  | not (gridArr ! (0, 0)) || not (gridArr ! (maxR, maxC)) = 0
  | otherwise = dp ! (maxR, maxC)
  where
    rows = length grid
    cols = length (head grid)
    maxR = rows - 1
    maxC = cols - 1

    gridArr :: Array (Int, Int) Bool
    gridArr = array ((0, 0), (maxR, maxC))
      [ ((r, c), (grid !! r) !! c)
      | r <- [0 .. maxR]
      , c <- [0 .. maxC]
      ]

    dp :: Array (Int, Int) Integer
    dp = array ((0, 0), (maxR, maxC))
      [ ((r, c), ways r c)
      | r <- [0 .. maxR]
      , c <- [0 .. maxC]
      ]

    ways :: Int -> Int -> Integer
    ways r c
      | not (gridArr ! (r, c)) = 0
      | r == 0 && c == 0          = 1
      | otherwise                 = fromUp + fromLeft
      where
        fromUp   = if r > 0 then dp ! (r - 1, c) else 0
        fromLeft = if c > 0 then dp ! (r, c - 1) else 0
