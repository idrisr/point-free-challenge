module Bluebird where

-- Replace each undefined with a point-free expression.
-- Use f, g, h, (.) and parentheses. Keep the left sides unchanged.

-- a x = f x
a :: (a -> b) -> a -> b
a f = undefined

-- b x = f (g x)
b :: (b -> c) -> (a -> b) -> a -> c
b f g = undefined

-- c x = f (g (h x))
c :: (c -> d) -> (b -> c) -> (a -> b) -> a -> d
c f g h = undefined

-- d x = f (f x)
d :: (a -> a) -> a -> a
d f = undefined

-- e x = f (g (f x))
e :: (a -> b) -> (b -> a) -> a -> b
e f g = undefined
