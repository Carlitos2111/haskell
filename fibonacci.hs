fibs :: [Integer]
fibs = 0 : 1 : zipWith (+) fibs (tail fibs)

primeros10 = take 10 fibs
-- [0,1,1,2,3,5,8,13,21,34]


-- Definición de la lista infinita de números primos
primos :: [Integer]
primos = criba [2..]
  where
    criba (p:xs) = p : criba [x | x <- xs, x `mod` p /= 0]

-- Función para probar la evaluación perezosa tomando los primeros 10
primeros10Primos :: [Integer]
primeros10Primos = take 10 primos

-- Función principal para imprimir el resultado
main :: IO ()
main = do
    putStrLn "Los primeros 10 números primos son:"
    print primeros10Primos