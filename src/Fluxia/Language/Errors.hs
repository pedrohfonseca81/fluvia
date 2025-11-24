module Fluxia.Language.Errors (invalidExpressionError, unexpectedEndError, unrecognizedSymbolError, invalidTerm, invalidExpression, invalidAtom) where

invalidExpressionError :: String
invalidExpressionError = "Invalid expression"

unexpectedEndError :: String
unexpectedEndError = "Unexpected end of input"

unrecognizedSymbolError :: Char -> String
unrecognizedSymbolError c = "Unrecognized symbol: " ++ [c]

invalidTerm :: String
invalidTerm = "Invalid term"

invalidExpression :: String
invalidExpression = "Invalid expression"

invalidAtom :: String
invalidAtom = "Invalid atom"