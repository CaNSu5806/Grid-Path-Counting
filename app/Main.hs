module Main where

import GridPaths
  ( Cell (..)
  , combinatorialPaths
  , countGeneratedPaths
  , countPathsWithObstacles
  , generatePaths
  , generatePathsWithObstacles
  , verifyFormula
  )

-- | Prints all generated paths, counts, and formula verification for a given grid size.
printCase :: Int -> Int -> IO ()
printCase r c = do
  let paths = generatePaths r c
      total = countGeneratedPaths r c
      formulaVal = combinatorialPaths r c
      ok = verifyFormula r c
  putStrLn $ "=== Grid: " ++ show r ++ "x" ++ show c ++ " ==="
  putStrLn $ "Total paths (generated): " ++ show total
  putStrLn $ "Combinatorial formula:   " ++ show formulaVal
  putStrLn $ "Formula verified:        " ++ show ok
  mapM_ print paths
  putStrLn ""

main :: IO ()
main = do
  -- Sample analysis across three different input sizes (2x2, 3x3, 4x3)
  printCase 2 2
  printCase 3 3
  printCase 4 3

  -- Sample 3x3 grid with a blocked center cell
  let blockedGrid =
        [ [Empty, Empty,   Empty]
        , [Empty, Blocked, Empty]
        , [Empty, Empty,   Empty]
        ]
      blockedPaths = generatePathsWithObstacles blockedGrid
  putStrLn "=== 3x3 Grid with Center Obstacle ==="
  putStrLn $ "Valid paths count: " ++ show (countPathsWithObstacles blockedGrid)
  mapM_ print blockedPaths
