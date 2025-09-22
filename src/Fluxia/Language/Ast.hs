module Fluxia.Language.Ast
  ( Token(..),
    Operator(..),
    Paren(..),
    symbolMapping,
    Expr(..)
  ) where

import qualified Data.Map as M

data Operator
  = OpPlus
  | OpMinus
  | OpStar
  | OpSlash
  deriving (Show, Eq)

data Paren
  = ParenOpen
  | ParenClose
  deriving (Show, Eq)

data Token
  = TokInt Integer
  | TokIdent String
  | TokOp Operator
  | TokParen Paren
  | TokComma
  | TokNewline
  deriving (Show, Eq)

data Expr
  = EInt Integer
  | EVar String
  | ECall String [Expr]
  | EStruct String [(String, Expr)]
  | EArray [Expr]
  | EBinOp Operator Expr Expr
  deriving (Show, Eq)

symbolMapping :: M.Map Char Token
symbolMapping =
  M.fromList
    [ ('+', TokOp OpPlus),
      ('-', TokOp OpMinus),
      ('*', TokOp OpStar),
      ('/', TokOp OpSlash),
      ('(', TokParen ParenOpen),
      (')', TokParen ParenClose),
      (',', TokComma)
    ]
