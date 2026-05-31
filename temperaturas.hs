celsiusToFahr :: Float -> Float
celsiusToFahr c = c * 9/5 + 32
 

temps = [0, 10, 20, 30]

tempsF = map celsiusToFahr temps

filtradas = filter (>50) tempsF

-- Función para calcular el promedio usando foldr
promedio :: [Float] -> Float
promedio [] = 0  -- Caso base para evitar división por cero
promedio xs = sumaTotal / cantidad
    where
        sumaTotal = foldr (+) 0 xs
        cantidad  = fromIntegral (length xs)