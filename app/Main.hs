module Main where

import GridPaths (countPathsWithObstacles, gridPaths)

main :: IO ()
main = do
  putStrLn "3x3 grid paths (no obstacles):"
  print (gridPaths 3 3)

  let sampleGrid =
        [ [True,  True,  True]
        , [True,  False, True]
        , [True,  True,  True]
        ]
  putStrLn "3x3 grid paths with center obstacle:"
  print (countPathsWithObstacles sampleGrid)
