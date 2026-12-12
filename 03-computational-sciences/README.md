# 03 · Computational Sciences

## Purpose

Connect mathematical models to executable numerical solutions: translate equations into algorithms, choose discretizations, build solvers and evaluate numerical accuracy.

## Scope

| Area | Topics |
| --- | --- |
| Scientific computing principles | Floating-point arithmetic, rounding, algorithmic complexity, software for numerics |
| Discretization | Finite Difference (FDM), Finite Volume (FVM), Finite Element (FEM), spectral methods |
| Time integration | Explicit and implicit Runge-Kutta, multistep, stiffness, IMEX, adaptive stepping |
| Linear and nonlinear solvers | Direct (LU, Cholesky), iterative (CG, GMRES), preconditioning, multigrid, Newton methods |
| Stability and convergence | Consistency, stability, Lax equivalence theorem, von Neumann analysis, CFL condition |
| Error analysis | Truncation, round-off, discretization and iteration error, order of accuracy |
| Boundary and initial conditions | Dirichlet, Neumann, Robin, periodic, characteristic-based treatment |
| Meshing | Structured and unstructured meshes, mesh quality, refinement, adaptivity |
| Inverse problems and estimation | Parameter estimation, regularization, data assimilation |
| Sensitivity and uncertainty | Sensitivity analysis, adjoint methods, uncertainty quantification |
| Multiphysics | Coupling strategies (monolithic, partitioned), operator splitting |
| Verification and validation | Code verification, solution verification, validation against data |

## Key practices

- **Order of accuracy:** measure the observed order on a refinement sequence and compare it with the theoretical order.
- **Method of manufactured solutions:** verify a solver when no analytical solution exists.
- **Grid convergence:** use systematic refinement and report a convergence estimate (for example Richardson extrapolation or GCI), not only a picture.
- **Conservation checks:** monitor discrete conservation of mass, momentum and energy.
- **Verification before validation:** first show the equations are solved correctly, then compare with experiment.

## Implementation focus

For each method, document the algorithm in pseudocode or equations, its stability limit, its cost and a minimal reference implementation. Cross-language implementations (Julia, C++, Python) are encouraged where they expose differences in accuracy or behaviour; see [07](../07-programming-and-computational-tools/README.md) and [10](../10-benchmarks-and-performance/README.md).

## Connections

- Uses [01 Mathematics](../01-mathematics/README.md); implements models from [02 Physics](../02-physics-and-engineering/README.md).
- Specialized in [04 CFD](../04-fluid-dynamics-and-cfd/README.md); scaled up in [06 HPC](../06-high-performance-computing/README.md).
- Verified in [09 Experiments](../09-experiments/README.md).

## Suggested references

- R. J. LeVeque, *Finite Difference Methods for Ordinary and Partial Differential Equations*
- R. J. LeVeque, *Finite Volume Methods for Hyperbolic Problems*
- L. N. Trefethen, *Spectral Methods in MATLAB*
- Y. Saad, *Iterative Methods for Sparse Linear Systems*
- P. J. Roache, *Verification and Validation in Computational Science and Engineering*
- W. L. Oberkampf and C. J. Roy, *Verification and Validation in Scientific Computing*
- T. J. R. Hughes, *The Finite Element Method*

## Study logs

- [MIT 2.29 Numerical Fluid Mechanics](study-mit-2-29/README.md): lecture-by-lecture notes and exercises.

## Policy

- A method write-up states the algorithm, its stability limit, its cost and its order of accuracy, with a source.
- No statement that a method or code "works" without numbers: observed order of accuracy, error norms and the configuration that produced them.
- Substantial implementations live in [08](../08-projects/README.md) and focused studies in [09](../09-experiments/README.md). This README holds the method documentation and links.
- Verification (correct solution of the equations) and validation (correct equations) are labelled separately everywhere.
