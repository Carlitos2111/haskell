module Listas where
import Data.Char

-- Solución al problema principal
cuadradosPares :: [Integer]
cuadradosPares = [x^2 | x <- [1..20], even x]

-- Solución al Reto 1
multiplosDeTres :: [Integer]
multiplosDeTres = take 10 [3, 6 ..]

reto2 :: [Integer]
reto2 = [1, 3 .. 15]

reto3 :: [Integer]
reto3 = [x * 2 | x <- [5..10]]

reto4 :: [Integer]
reto4 = take 8 [5, 10 ..]

reto5 :: [Integer]
reto5 = [x^2 | x <- [1..50], x `mod` 3 == 0, x > 10]

reto6 :: [(Integer, Integer)]
reto6 = [(x, x^3) | x <- [1..5]]

reto7 :: [Char]
reto7 = [toUpper c | c <- ['m'..'z']]

reto8 :: [(Integer, Char)]
reto8 = [(x, y) | x <- [1, 2, 3], y <- ['a', 'b']]

reto9 :: [(Integer, Integer, Integer)]
reto9 = [(x, y, x * y) | x <- [1..3], y <- [1..10]]

-- Función principal para mostrar todos los resultados
mostrarResultados :: IO ()
mostrarResultados = do
    putStrLn "Cuadrados de números pares del 1 al 20:"
    print cuadradosPares
    
    putStrLn "\nPrimeros 10 múltiplos de 3:"
    print multiplosDeTres

