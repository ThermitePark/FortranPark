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
problems/
└─ problem#/
   ├─ README.md      # problem statement
   ├─ solution.f     # my Fortran 77 solution
   └─ tests/         # input and expected output
grader/              # one grader for every problem
```

`problems/` holds every problem, from the basics up to classic C++ algorithm problems, each in its own `problem#` folder and solved in Fortran 77. A single grader in `grader/` grades all of them.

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

| # | Problem | Topic | Status |
|---|---|---|---|
| 001 | Two Sum | Array | ⬜ |
