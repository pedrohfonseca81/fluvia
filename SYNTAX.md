# OVERVIEW

This file is intended to demonstrate the syntax of the language that is being developed.  
It serves as an example and may be changed at any time as the language evolves. 

---

# GRAMMAR

The simplified formal grammar of the language, in EBNF style for display purposes, is as follows:

```bnf
<program> ::= { <struct_def> | <function_def> }*

<struct_def> ::= "struct" <identifier> ["<" <type_param> ">"] "{" { <struct_field> ","? }* "}"

<struct_field> ::= <identifier> ":" <type_expr>

<function_def> ::= "fn" <identifier> ["<" <type_param> ["=" <type_expr>] ">"] 
                   "(" <param_list>? ")" <return_type>? "{" { <statement> }* "}"

<param_list> ::= <param> { "," <param> }*

<param> ::= <identifier> ":" <type_expr>

<return_type> ::= "->" <type_expr> | <type_expr>?

<statement> ::= <variable_decl> 
              | <expression>

<variable_decl> ::= "let" <identifier> ":" <type_expr> "=" <expression>

<expression> ::= <literal>
               | <identifier>
               | <function_call>
               | <array_expr>
               | <binary_op>
               | <at_expr>

<function_call> ::= <identifier> "(" <expression_list>? ")"

<expression_list> ::= <expression> { "," <expression> }*

<array_expr> ::= "[" <expression_list>? "]"

<binary_op> ::= <expression> <operator> <expression>

<operator> ::= "+" | "-" | "*" | "/" | "%"

<at_expr> ::= "@" <identifier> ["(" <type_expr> ")"]

<type_expr> ::= <identifier>
              | <identifier> "<" <type_expr> > 
              | <at_expr>

<type_param> ::= <identifier>

<literal> ::= <integer> | <float> | <string> | <boolean>

<identifier> ::= /[a-zA-Z_][a-zA-Z0-9_]*/

<integer> ::= /[0-9]+/

<float> ::= /[0-9]+\.[0-9]+/

<string> ::= /"([^"\\]|\\.)*"/

<boolean> ::= "true" | "false"
```

# AST

The Abstract Syntax Tree (AST) represents the hierarchical structure of source code in a form that is easy for the compiler or interpreter to analyze and manipulate. Each node corresponds to a language construct, such as a variable, function call, struct, or array.

Below are examples that map your language syntax to the AST representation:

## BINARY OPERATION

### SYNTAX

```
5 * multiplier
```

### REPRESENTATION

```
binaryAST :: Expr
binaryAST = EBinOp OpStar (EInt 5) (EVar "multiplier")

```
## ARRAY OF NODES

### SYNTAX
```
[
    Node { value: 1, children: [] },
    Node { value: 2, children: [] }
]
```

### REPRESENTATION
```
arrayAST :: Expr
arrayAST = EArray
    [ EStruct "Node" [("value", EInt 1), ("children", EArray [])]
    , EStruct "Node" [("value", EInt 2), ("children", EArray [])]
    ]
```