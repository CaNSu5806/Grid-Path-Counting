module GridPaths
  ( Step (..)
  , Cell (..)
  , Path
  , generatePaths
  , countGeneratedPaths
  , generatePathsWithObstacles
  , countPathsWithObstacles
  , combinatorialPaths
  , verifyFormula
  ) where

-- | Movement directions: Right (R) or Down (D).
data Step = R | D
  deriving (Show, Eq)

-- | Grid cell state: Traversable (Empty) or Obstacle (Blocked).
data Cell = Empty | Blocked
  deriving (Show, Eq)

-- | A valid path from the top-left start cell to the bottom-right goal cell.
type Path = [Step]

-- | Generates ALL valid paths from (0, 0) to (rows - 1, cols - 1)
-- | in an obstacle-free grid using only Right (R) and Down (D) moves.
-- |
-- | Duplicate avoidance strategy: At each step, the recursion advances strictly
-- | forward either right (c + 1) or down (r + 1). Because there are no backward
-- | moves or cycles, and each unique step sequence maps one-to-one to a unique
-- | sequence of coordinates, no path is ever generated more than once.
generatePaths :: Int -> Int -> [Path]
generatePaths rows cols
  | rows <= 0 || cols <= 0 = []
  | otherwise              = go 0 0
  where
    targetR = rows - 1
    targetC = cols - 1

    go :: Int -> Int -> [Path]
    go r c
      | r == targetR && c == targetC = [[]]
      | r > targetR || c > targetC   = []
      | otherwise =
          [ R : p | c < targetC, p <- go r (c + 1) ]
          ++
          [ D : p | r < targetR, p <- go (r + 1) c ]

-- | Returns the total number of generated valid paths in an obstacle-free grid.
countGeneratedPaths :: Int -> Int -> Int
countGeneratedPaths rows cols = length (generatePaths rows cols)

-- | Generates all valid paths from (0, 0) to the bottom-right corner
-- | in a 2D grid containing obstacles (Blocked cells).
generatePathsWithObstacles :: [[Cell]] -> [Path]
generatePathsWithObstacles grid
  | not isValidGrid = []
  | cellAt 0 0 == Blocked || cellAt targetR targetC == Blocked = []
  | otherwise = go 0 0
  where
    rows = length grid
    cols = if null grid then 0 else length (head grid)
    isValidGrid = rows > 0 && cols > 0 && all (\row -> length row == cols) grid
    targetR = rows - 1
    targetC = cols - 1

    cellAt :: Int -> Int -> Cell
    cellAt r c = (grid !! r) !! c

    go :: Int -> Int -> [Path]
    go r c
      | r > targetR || c > targetC   = []
      | cellAt r c == Blocked        = []
      | r == targetR && c == targetC = [[]]
      | otherwise =
          map (R :) (go r (c + 1))
          ++
          map (D :) (go (r + 1) c)

-- | Returns the total number of valid paths in a grid with obstacles.
countPathsWithObstacles :: [[Cell]] -> Int
countPathsWithObstacles grid = length (generatePathsWithObstacles grid)

-- | Computes the theoretical number of paths in an obstacle-free r x c grid
-- | using the binomial coefficient C((r - 1) + (c - 1), r - 1).
combinatorialPaths :: Int -> Int -> Integer
combinatorialPaths rows cols
  | rows <= 0 || cols <= 0 = 0
  | otherwise              = choose (n + k) k
  where
    n = rows - 1
    k = cols - 1

    choose :: Int -> Int -> Integer
    choose total r = goComb total (min r (total - r))
      where
        goComb _ 0 = 1
        goComb m i = (goComb (m - 1) (i - 1) * fromIntegral m) `div` fromIntegral i

-- | Verifies that the generated path count matches the combinatorial formula.
verifyFormula :: Int -> Int -> Bool
verifyFormula rows cols =
  toInteger (countGeneratedPaths rows cols) == combinatorialPaths rows cols
