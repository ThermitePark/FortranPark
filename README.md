# Fortran 77 Practice Park

> Missing from coding tests, yet still at work in scientific computing.

![Fortran 77 Practice Park](assets/overview-en.png)

<sub>Korean version of the overview: [assets/overview.png](assets/overview.png)</sub>

## Motivation

### Coding tests

Major coding tests offer languages such as **Python, C++, Java and JavaScript**.
**Fortran 77 is not on the supported list**, so there is nowhere to practice it.

### Science and engineering

Fortran is still in active use. In these fields, code that is decades old still runs today:

| Field | Examples |
|---|---|
| Fluid dynamics | CFD solvers |
| Physics | Simulations |
| Numerics | BLAS · LAPACK |
| Climate | Weather models |

**So I write my own problems**, to be ready for real code.

## How this repository works

```
① Write a problem  →  ② Solve in Fortran 77  →  ③ Grade with grader  →  ④ Log on GitHub
        ↑                                                                        │
        └────────────────────────────────────────────────────────────────────────┘
```

1. **Write a problem**: describe the task, its input and output, and examples.
2. **Solve in Fortran 77**: write the solution in fixed-form Fortran 77.
3. **Grade with grader**: one shared grader compiles the solution and checks it against the test cases.
4. **Log on GitHub**: commit the problem and solution to keep a record of progress.

## Repository layout

```
problem#/
├─ README.md      # problem statement
├─ solution.f     # my Fortran 77 solution
└─ tests/         # input and expected output
grader/           # one grader for every problem
```

Each problem, from the basics up to classic C, Python algorithm problems, has its own `problem#` folder and is solved in Fortran 77. A single grader in `grader/` grades all of them.

## Fortran 77 traits to get used to

- **Fixed form**: code goes only in columns 7–72
- **Labeled `DO` loops** and `GOTO`
- **`IMPLICIT`** typing rules
- **`COMMON` blocks** and static arrays
- **Formatted `READ` / `WRITE`**

## Goal

**Get comfortable with Fortran 77.**

Learn its syntax and mindset by porting algorithms, then read and fix legacy CFD and physics code with confidence.

## Progress

**Solved**: passes every test · **Ready**: problem written, not solved yet · **Planned**: not written yet

### Stage 1: Language basics

| # | Topic | Problem | Status |
|---|---|---|---|
| [0](problem0/README.md) | Program structure | Sum of three integers: `PROGRAM`, column rules, `FORMAT` | Solved |
| [1](problem1/README.md) | Variable declarations | Area of a circle: data types, `PARAMETER` | Solved |
| [2](problem2/README.md) | Arithmetic | Quotient, remainder and real division: `MOD`, `**`, `REAL` | Solved |
| [3](problem3/README.md) | Conditionals | Laminar or turbulent flow: `IF`, `.LT.`, `.OR.` | Solved |
| [4](problem4/README.md) | Loops | Sum, average, max and min: `DO` / `CONTINUE` | Solved |
| [5](problem5/README.md) | Nested loops | Multiplication table: nested `DO`, aligned output | Solved |
| [6](problem6/README.md) | Loops with `GOTO` | Greatest common divisor: a `while` loop from `IF` and `GOTO` | Solved |
| [7](problem7/README.md) | 1D arrays | Mean and standard deviation: array declaration, `SQRT` | Solved |
| [8](problem8/README.md) | 2D arrays | Matrix multiplication: column-major order, implied `DO` | Ready |
| [9](problem9/README.md) | Strings | Palindrome check: substrings `S(I:I)`, `LEN` | Ready |

### Stage 2: Subprograms and legacy features

| # | Topic | Problem | Status |
|---|---|---|---|
| [10](problem10/README.md) | `FUNCTION` | Prime check: writing functions, return values | Ready |
| 11 | `SUBROUTINE` | Swapping values and arrays: `CALL`, pass by reference | Planned |
| 12 | `COMMON` blocks | Shared material properties: global data, `BLOCK DATA` | Planned |
| 13 | File I/O | Reading and writing a grid file: `OPEN`, `END=` | Planned |
| 14 | Double precision | Comparing round-off error: `DOUBLE PRECISION`, `1.0D0` | Planned |
| 15 | Reading old code | Untangling spaghetti code: implicit typing, arithmetic `IF`, computed `GOTO` | Planned |

### Stage 3: Algorithms

| # | Topic | Problem | Status |
|---|---|---|---|
| 16 | Sorting | Bubble and insertion sort: passing arrays to subprograms | Planned |
| 17 | Binary search | Searching a sorted array: managing the search range | Planned |
| 18 | Two Sum | Brute force and two pointers | Planned |
| 19 | Stack | Matching brackets: a stack built from an array | Planned |
| 20 | Dynamic programming | Climbing stairs and knapsack: DP tables | Planned |
| 21 | Breadth-first search | Shortest path in a maze: a queue built from an array | Planned |
| 22 | Depth-first search | Number of islands: a stack instead of recursion | Planned |
| 23 | Shortest path | Dijkstra's algorithm: adjacency matrix | Planned |

### Stage 4: Numerical methods

| # | Topic | Problem | Status |
|---|---|---|---|
| 24 | Root finding | Newton's method: convergence test, `EXTERNAL` | Planned |
| 25 | Numerical integration | Trapezoidal and Simpson's rules: functions as arguments | Planned |
| 26 | Linear systems | Gaussian elimination: pivoting | Planned |
| 27 | Tridiagonal systems | Thomas algorithm (TDMA) | Planned |
| 28 | Ordinary differential equations | Fourth-order Runge–Kutta: time stepping | Planned |
| 29 | 1D heat conduction | Finite differences: grid, boundary conditions, stability limit | Planned |
| 30 | 2D steady heat conduction | Gauss–Seidel iteration: 2D grid, residual, convergence | Planned |

### Stage 5: Numerical toolkit

| # | Topic | Problem | Status |
|---|---|---|---|
| 31 | Interpolation | Cubic spline: reuses the TDMA from #27 | Planned |
| 32 | Least squares | Line and polynomial fits: normal equations | Planned |
| 33 | LU decomposition | Several right-hand sides: separate factor and solve steps | Planned |
| 34 | Eigenvalues | Power method: vector normalization, convergence | Planned |
| 35 | Random numbers | Monte Carlo estimate of pi: a hand-written generator, `SAVE` | Planned |
| 36 | Fourier transform | FFT: `COMPLEX`, bit reversal | Planned |
| 37 | Conjugate gradient | Symmetric positive definite systems: matrix-free iteration | Planned |

### Stage 6: Partial differential equations

| # | Topic | Problem | Status |
|---|---|---|---|
| 38 | SOR | Speeding up #30: relaxation factor, iteration counts | Planned |
| 39 | Crank–Nicolson | Solving #29 implicitly with the TDMA | Planned |
| 40 | ADI | 2D transient heat conduction: splitting by direction | Planned |
| 41 | Advection equation | Upwind scheme: CFL condition, numerical diffusion | Planned |
| 42 | Lax–Wendroff | Comparison with #41: second-order accuracy, oscillations | Planned |
| 43 | Burgers' equation | Shock formation: nonlinear term, conservative form | Planned |
| 44 | Finite volume method | 1D convection–diffusion: face fluxes, Péclet number | Planned |
| 45 | Compressible flow | Sod shock tube: Euler equations | Planned |

### Stage 7: CFD and legacy code

| # | Topic | Problem | Status |
|---|---|---|---|
| 46 | Stream function–vorticity | Lid-driven cavity: 2D flow without solving for pressure | Planned |
| 47 | Pressure Poisson equation | Staggered grid, Neumann boundary conditions | Planned |
| 48 | Projection method | Lid-driven cavity again: velocity–pressure coupling, comparison with #46 | Planned |
| 49 | Libraries | Linear systems with BLAS and LAPACK: linking, comparison with #26 | Planned |
| 50 | Capstone | Fixing a buggy legacy CFD code: reading, debugging, cleanup | Planned |
