-- Función para calcular el área de un círculo
area :: Float -> Float
area r = pi * r ^ 2

-- Función pura para el perímetro de un círculo, utilizando el área calculada
perimetro :: Float -> Float
perimetro r = (2 * area r) / r