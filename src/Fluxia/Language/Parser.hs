module Fluxia.Language.Parser (parse) where

import Fluxia.Language.Ast
import Fluxia.Language.Errors (invalidAtom)

isAddOp :: Token -> Bool
isAddOp (TokOp OpPlus) = True
isAddOp (TokOp OpMinus) = True
isAddOp _ = False

isMulOp :: Token -> Bool
isMulOp (TokOp OpStar) = True
isMulOp (TokOp OpSlash) = True
isMulOp _ = False

parseLeftAssoc :: (Token -> Bool) -> ([Token] -> Expr) -> ([Token] -> Expr) -> [Token] -> Expr
parseLeftAssoc predicate currentParser nextParser tokens =
  case break predicate (reverse tokens) of
    (rRev, TokOp op : lRev) ->
      EBinOp
        op
        (currentParser (reverse lRev))
        (nextParser (reverse rRev))
    _ -> nextParser tokens

parseExpression :: [Token] -> Expr
parseExpression = parseLeftAssoc isAddOp parseExpression parseTerm

parseTerm :: [Token] -> Expr
parseTerm = parseLeftAssoc isMulOp parseTerm parseAtom

parseAtom :: [Token] -> Expr
parseAtom [TokInt n] = EInt n
parseAtom [TokIdent nm] = EVar nm
parseAtom _ = error invalidAtom

parse :: Either String [Token] -> Expr
parse (Left err) = error err
parse (Right tokens) = parseExpression tokens