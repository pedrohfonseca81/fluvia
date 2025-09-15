module Main (main) where


import qualified Data.Text as T
import Fluxia.Language.Lexer (tokenize)

main :: IO ()
main = do
  let input = "2 + 2\n1 + 1\n"
  let tokens = tokenize (T.pack input)
  print tokens