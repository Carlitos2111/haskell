 -- Recursivo
factorial :: Integer -> Integer
factorial 0 = 1
factorial n = n * factorial (n - 1)

 -- Con foldl
factorial' :: Integer -> Integer
factorial' n = foldl (*) 1 [1..n]

-- Función principal
main :: IO ()
main = do
    putStrLn "Factorial de 5 (recursivo):"
    print (factorial 5)

    putStrLn "Factorial de 5 (con foldl):"
    print (factorial' 5)

    putStrLn "Factorial de 10 (recursivo):"
    print (factorial 10)

-- Fibonacci con recursión tradicional
fibRec :: Integer -> Integer
fibRec 0 = 0
fibRec 1 = 1
fibRec n = fibRec (n - 1) + fibRec (n - 2)

-- Fibonacci con zipWith (generando una lista infinita)
fibs :: [Integer]
fibs = 0 : 1 : zipWith (+) fibs (tail fibs)

-- Con recursión explícita
sumaRec :: [Integer] -> Integer
sumaRec [] = 0
sumaRec (x:xs) = x + sumaRec xs

-- Con foldl
sumaFold :: [Integer] -> Integer
sumaFold xs = foldl (+) 0 xs

-- Con recursión
longRec :: [a] -> Integer
longRec [] = 0
longRec (_:xs) = 1 + longRec xs

-- Con foldl
longFold :: [a] -> Integer
longFold xs = foldl (\acc _ -> acc + 1) 0 xs

-- Con recursión
miMapRec :: (a -> b) -> [a] -> [b]
miMapRec _ [] = []
miMapRec f (x:xs) = f x : miMapRec f xs

-- Con foldr
miMapFold :: (a -> b) -> [a] -> [b]
miMapFold f xs = foldr (\x acc -> f x : acc) [] xs

aplicarDosVeces :: (a -> a) -> a -> a
aplicarDosVeces f x = f (f x)

-- Con foldr
factorialFoldr :: Integer -> Integer
factorialFoldr n = foldr (*) 1 [1..n]