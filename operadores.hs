import Data.List (sort)
import Prelude hiding ((<*>))

(<+>) :: Ord a => [a] -> [a] -> [a]
xs <+> ys = sort (xs ++ ys)

-- 1. Operador (.*)
(.*) :: Num a => a -> [a] -> [a]
n .* xs = map (*n) xs

-- 2. Operador (<&>)
(<&>) :: (a -> Bool) -> [a] -> [a]
p <&> xs = filter p xs

-- 3. Operador (>.>)
(>.>) :: (a -> b) -> (b -> c) -> (a -> c)
f >.> g = g . f

-- Operador (<*>)
(<*>) :: [a -> b] -> [a] -> [b]
fs <*> xs = [f x | f <- fs, x <- xs]

-- Operador (<->)
(<->) :: Eq a => [a] -> [a] -> [a]
xs <-> ys = filter (not . (`elem` ys)) xs