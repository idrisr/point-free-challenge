import qualified Bluebird as B
import Control.Exception (ErrorCall, evaluate, try)
import Control.Monad (unless)
import System.Exit (exitFailure)

samples :: [Int -> Int]
samples = [(+1), (*2), negate, const 3]

check :: (String, Bool) -> IO Bool
check (name, test) = do
  result <- try (evaluate test) :: IO (Either ErrorCall Bool)
  let status = case result of
        Right True -> "pass"
        Right False -> "try again"
        Left _ -> "unfinished or runtime error"
  putStrLn (name ++ "  " ++ status)
  pure (status == "pass")

main :: IO ()
main = do
  let cases = [(f,g,h,x) | f <- samples, g <- samples, h <- samples, x <- [-5..5]]
      test name p = (name, all (\(f,g,h,x) -> p f g h x) cases)
  results <- mapM check
    [ test "a" (\f _ _ x -> B.a f x == f x)
    , test "b" (\f g _ x -> B.b f g x == f (g x))
    , test "c" (\f g h x -> B.c f g h x == f (g (h x)))
    , test "d" (\f _ _ x -> B.d f x == f (f x))
    , test "e" (\f g _ x -> B.e f g x == f (g (f x)))
    ]
  unless (and results) exitFailure
