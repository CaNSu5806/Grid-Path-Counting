# Grid Path Counting (Haskell)

A functional programming implementation in Haskell that solves the **Grid Path Counting** problem for the Functional Programming Term Project (Bandırma Onyedi Eylül University, Department of Computer Engineering).

## Problem Overview

Given a 2D rectangular grid of dimensions $r \times c$, the program generates all valid paths from the top-left cell $(0, 0)$ to the bottom-right cell $(r - 1, c - 1)$ moving strictly **Right (`R`)** or **Down (`D`)**, computes the total number of valid paths, supports obstacle cells (`Blocked`), and verifies the obstacle-free path count against the theoretical binomial coefficient formula:

$$\text{Total Paths} = \binom{(r - 1) + (c - 1)}{r - 1}$$

## Project Structure

```text
Grid-Path-Counting/
├── src/
│   └── GridPaths.hs    # Core ADTs, recursive path generation, obstacle handling, and formula verification
├── app/
│   └── Main.hs         # Entry point demonstrating multiple grid sizes and an obstacle test case
├── .gitignore
└── README.md
```

## Prerequisites

- **GHC** (Glasgow Haskell Compiler) along with **runghc** and **GHCi** installed on your system.

## How to Run

### 1. Run the Main Demonstration Program

From the repository root directory, run:

```bash
runghc -isrc app/Main.hs
```

### 2. Compile and Run the Executable

```bash
ghc -isrc app/Main.hs -o grid-paths
./grid-paths
```

### 3. Interactive Testing with GHCi

Launch GHCi with the `src` directory included:

```bash
ghci -isrc src/GridPaths.hs
```

Example commands inside GHCi:

```haskell
-- Generate all valid paths in a 2x2 grid
generatePaths 2 2

-- Count total valid paths in a 3x3 grid
countGeneratedPaths 3 3

-- Verify generated count against the combinatorial formula for a 4x3 grid
verifyFormula 4 3

-- Count valid paths in a 3x3 grid with a center obstacle
countPathsWithObstacles [[Empty, Empty, Empty], [Empty, Blocked, Empty], [Empty, Empty, Empty]]
```

## Key Features & Functional Concepts

- **Algebraic Data Types (ADTs):** Uses `data Step = R | D` and `data Cell = Empty | Blocked` for expressive, type-safe modeling.
- **Duplicate Avoidance:** At every recursive state $(r, c)$, the algorithm branches strictly forward to $(r, c + 1)$ (`R`) or $(r + 1, c)$ (`D`). Because backward moves are impossible (forming a Directed Acyclic Graph) and each step sequence maps bijectively to a unique coordinate trajectory, no valid path is ever generated more than once.
- **Independent Mathematical Verification:** Cross-checks the generated path count (`length . generatePaths`) against exact `Integer` binomial coefficient calculation (`combinatorialPaths`).
