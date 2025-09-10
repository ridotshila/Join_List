module Main where

-- Assertion function
assert :: (Eq a, Show a) => String -> a -> a -> String
assert itemNameTested expected actual =
  if expected == actual
    then "[Pass] : " ++ itemNameTested ++ " Answer : " ++ show actual
    else "[Fail] : " ++ itemNameTested ++
         " Expected : " ++ show expected ++
         " But got : " ++ show actual

-- Function to join two lists
joinList :: [a] -> [a] -> [a]
joinList [] ys     = ys
joinList (x:xs) ys = x : joinList xs ys

-- Main program with tests
main :: IO ()
main = do
  let joinA = joinList [1,2,3] [4,5,6]
  print $ assert "Join numbers" [1,2,3,4,5,6] joinA

  let joinB = joinList ['a','b'] ['c','d','e']
  print $ assert "Join chars" ['a','b','c','d','e'] joinB

  let joinC = joinList ["hello","world"] ["Rido","Rokhe"]
print $ assert "Join strings" ["hello","world","Rido","Rokhe"] joinC

  let joinD = joinList [] [True,False,True]
  print $ assert "Join empty with booleans" [True,False,True] joinD
