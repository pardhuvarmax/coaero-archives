# 12 · Courses and Learning Resources

## Purpose

Structured learning paths and trusted external resources, organised to follow the archive's progression.

## Learning paths

| # | Path | Main directories | Outcome |
| --- | --- | --- | --- |
| 1 | Mathematical foundations | [01](../01-mathematics/README.md) | Calculus, linear algebra, vector calculus, ODE/PDE |
| 2 | Scientific programming | [07](../07-programming-and-computational-tools/README.md) | Working fluency in Julia, C++ and Python |
| 3 | Numerical methods | [03](../03-computational-sciences/README.md) | Discretization, stability, solvers, verification |
| 4 | Fluid mechanics | [02](../02-physics-and-engineering/README.md), [04](../04-fluid-dynamics-and-cfd/README.md) | Governing equations and flow physics |
| 5 | CFD | [04](../04-fluid-dynamics-and-cfd/README.md) | Building and validating flow solvers |
| 6 | Aerospace propulsion | [05](../05-aerospace-sciences/README.md) | Nozzles, combustion, turbomachinery |
| 7 | HPC and parallel programming | [06](../06-high-performance-computing/README.md) | OpenMP, MPI, GPU, scaling |
| 8 | Computational research | [11](../11-research-and-literature/README.md) | Reproducing and extending published work |

Paths 1–3 are prerequisites for 4–6; path 2 can proceed in parallel with 1. Path 7 needs working serial solvers from 3–5.

## Resource types to track

University courses, open lecture series, textbooks, official documentation, tutorials, and community resources for Julia, C++, Python, CFD, HPC and GPU programming.

## Entry standard

For each resource record: title, author or institution, URL or ISBN, level, which learning path it serves, and a one-line reason it is worth using. Add resources only after using them or verifying that they exist, and note the date a link was last checked.

## Starting textbooks (by path)

1. G. Strang, *Introduction to Linear Algebra*; J. Stewart, *Calculus*
2. Julia: official manual (<https://docs.julialang.org>); C++: <https://en.cppreference.com>; Python: <https://docs.python.org/3/tutorial/>
3. R. J. LeVeque, *Finite Difference Methods for ODEs and PDEs*; L. N. Trefethen and D. Bau, *Numerical Linear Algebra*
4. F. M. White, *Fluid Mechanics*
5. J. H. Ferziger and M. Perić, *Computational Methods for Fluid Dynamics*; H. K. Versteeg and W. Malalasekera, *An Introduction to CFD*
6. G. P. Sutton and O. Biblarz, *Rocket Propulsion Elements*; J. D. Mattingly, *Elements of Propulsion*
7. G. Hager and G. Wellein, *Introduction to HPC for Scientists and Engineers*; D. B. Kirk and W. W. Hwu, *Programming Massively Parallel Processors*
8. See [11](../11-research-and-literature/README.md)

## Course materials stored in this repository

| Course | Level | Paths | Licence |
| --- | --- | --- | --- |
| [MIT 2.29 Numerical Fluid Mechanics, Spring 2015](mit-2-29-numerical-fluid-mechanics/README.md) (Lermusiaux; 25 lectures, 6 problem sets, 2 quizzes, MATLAB scripts) | Graduate | 3 (numerical methods), 5 (CFD) | CC BY-NC-SA 4.0, **not** MIT |

Third-party course files keep their own licence, which is stated in the course README.

## Documentation hubs

- SciML: <https://docs.sciml.ai> · OpenFOAM: <https://www.openfoam.org> · SU2 tutorials: <https://su2code.github.io/tutorials/home/> · ParaView: <https://docs.paraview.org> · PETSc: <https://petsc.org/release/>

## Progress tracking

Record progress as dated entries in this README (what was completed, what remains). Detailed study notes belong with the relevant topic README, not in separate files.

## Policy

- **Link by default.** Store course files only when their licence permits redistribution (for example MIT OpenCourseWare under CC BY-NC-SA 4.0).
- Each stored course gets its own directory containing its licence text, copyright holder, source URL, retrieval date and a note of any changes, plus a row in the root README's third-party table. Keep it apart from original work.
- Do not store paywalled course content, textbooks, solution manuals, or other people's graded solutions.
- Add a resource to the lists only after using it or verifying it exists, and record when its link was last checked.
- Your own notes and solutions belong in the relevant domain directory or [09](../09-experiments/README.md), not inside a third-party course directory.
