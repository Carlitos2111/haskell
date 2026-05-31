-- Definición de tipos de datos para figuras geométricas
data Figura = Circulo Float | Rectangulo Float Float | Triangulo Float Float

-- Función para calcular el área de una figura geométrica
areaFigura :: Figura -> Float

-- Implementación de la función para calcular el área de un círculo y un rectángulo
areaFigura (Circulo r) = pi * r ^ 2
areaFigura (Rectangulo b h) = b * h
areaFigura (Triangulo b h) = (b * h) / 2