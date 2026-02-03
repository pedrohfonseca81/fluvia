# Fluxia

Fluxia is an experimental functional programming language designed to be super simple and compile to the Erlang VM (BEAM). Ideally, it combines the clean, minimalist syntax of modern functional languages with the robust, concurrent runtime of Erlang.

> **Note:** This project is currently in the early stages of development and study. The syntax is experimental and **subject to change at any moment**. The goal is to be as simple as possible while leveraging the robust concurrency and fault tolerance advantages of the BEAM.

## Features

- **Simplicity**: Minimalist syntax and semantics.
- **Functional**: Immutable data, first-class functions, and pattern matching (planned).
- **BEAM Backend**: Compilies to Erlang Core/BEAM bytecode for massive concurrency and fault tolerance.

## Getting Started

### Prerequisites

- [Haskell Stack](https://docs.haskellstack.org/en/stable/README/)
- [Erlang/OTP](https://www.erlang.org/) (for running compiled code in the future)

### Building

Clone the repository and build the project using Stack:

```bash
git clone https://github.com/pedrohfonseca81/fluxia.git
cd fluxia
stack build
```

### Running

To run the current interpreter/parser test:

```bash
stack run
```

## Syntax Example

Here is a glimpse of what Fluxia looks like:

```fluxia
struct Point {
  x: Int,
  y: Int
}

fn add(a: Int, b: Int) -> Int {
  a + b
}

fn main() {
  let result: Int = add(10, 20)
  let p: Point = Point { x: 10, y: 20 }
}
```

See [SYNTAX.md](SYNTAX.md) for more details.

## Roadmap / Status

### Completed ✅
- [x] **Lexer**: Tokenization of integers, identifiers, and basic operators.
- [x] **AST**: Basic Abstract Syntax Tree definition (`Expr`, `Token`, etc.).
- [x] **Parser**: Initial parser implementation for expressions and term evaluation.

### To Do 📝
- [ ] **Enhance Parser**:
    - [ ] Support for `struct` definitions and instantiation.
    - [ ] Support for function definitions (`fn`).
    - [ ] Control flow (if/else, recursions).
- [ ] **Type Checker**: Implement a type system to validate code before compilation.
- [ ] **Compiler (BEAM)**: Implement code generation for Erlang Core or BEAM bytecode.
- [ ] **CLI**: Add command-line arguments to read from files (e.g., `fluxia run main.flx`).
- [ ] **Standard Library**: Create a foundational standard library.

## License

This project is licensed under the BSD-3-Clause License.
