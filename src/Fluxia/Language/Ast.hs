module Fluxia.Language.Ast (Token (..), Operator (..), Paren (..), symbolMapping) where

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
  | TokOp Operator
  | TokParen Paren
  | TokNewline
  deriving (Show, Eq)

-- TODO: Position
data Position = Position
  { line :: Int,
    column :: Int
  }

symbolMapping :: M.Map Char Token
symbolMapping =
  M.fromList
    [ ('+', TokOp OpPlus),
      ('-', TokOp OpMinus),
      ('*', TokOp OpStar),
      ('/', TokOp OpSlash),
      ('(', TokParen ParenOpen),
      (')', TokParen ParenClose)
    ]