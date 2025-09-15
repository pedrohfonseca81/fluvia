{-# LANGUAGE OverloadedStrings #-}

module Fluxia.Language.Lexer (tokenize) where

import Data.Char (isDigit)
import qualified Data.Map as M
import qualified Data.Text as T
import Fluxia.Language.Ast (Token (..), symbolMapping)

type ParseResult = (Token, T.Text)

tokenize :: T.Text -> Either String [Token]
tokenize = scanTokens . T.strip

scanTokens :: T.Text -> Either String [Token]
scanTokens txt
  | T.null txt = Right []
  | otherwise = do
      (token, rest) <- scanToken txt
      let rest' = T.dropWhile isWhitespace rest
      tokens <- scanTokens rest'
      return (token : tokens)

scanToken :: T.Text -> Either String ParseResult
scanToken txt =
  case T.uncons txt of
    Nothing -> Left "Unexpected end of input."
    Just (c, cs) ->
      if c == '\n' then
        Right (TokNewline, cs)
      else if isDigit c then
        parseNumber txt
      else
        parseSymbol txt

parseNumber :: T.Text -> Either String ParseResult
parseNumber s =
    let (numStr, rest) = T.span isDigit s
    in Right (TokInt (read (T.unpack numStr)), rest)

parseSymbol :: T.Text -> Either String ParseResult
parseSymbol s = case T.uncons s of
  Nothing -> Left "Unexpected end of input."
  Just (c, cs) -> case M.lookup c symbolMapping of
    Just token -> Right (token, cs)
    Nothing -> Left $ "Unrecognized symbol: '" ++ [c] ++ "'"

isWhitespace :: Char -> Bool
isWhitespace c = c == ' ' || c == '\t'