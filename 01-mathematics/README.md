# 01 · Mathematics

## Purpose

Build the mathematical foundation needed for physical modelling and numerical simulation, with emphasis on the structures that recur in CFD, heat transfer, fluid and structural mechanics and propulsion.

## Scope

| Area | Topics | Where it is used |
| --- | --- | --- |
| Calculus | Limits, differentiation, integration, multivariable calculus, Taylor series | Truncation-error analysis, derivations |
| Linear algebra | Matrices, vector spaces, eigenvalues/eigenvectors, LU/QR/SVD, conditioning | Linear solvers, stability, modal analysis |
| Vector calculus | Gradient, divergence, curl, Laplacian, Gauss/Stokes theorems | Conservation laws, finite volume method |
| Differential equations | ODEs, PDEs, initial and boundary conditions, classification (elliptic/parabolic/hyperbolic), well-posedness | Governing equations |
| Numerical analysis | Approximation, interpolation, quadrature, finite differences, root finding | Discretization |
| Probability and statistics | Random variables, distributions, inference, estimation | Turbulence statistics, uncertainty quantification |
| Optimization | Linear, nonlinear and constrained methods, gradients, adjoint ideas | Design optimization, parameter estimation |
| Tensor mathematics | Index notation, tensor operations, coordinate transformations, tensor calculus | Stress, strain, turbulence closure |
| Fourier and transform methods | Fourier series/transforms, spectral analysis, Laplace transform | Von Neumann stability, spectral methods, signals |
| Dimensional analysis | Buckingham Pi, similarity, non-dimensionalization | Reynolds, Mach, Prandtl numbers; scaling |
| Mathematical modelling | Governing equations, assumptions, closure, scale separation | All simulation work |

## Subdirectories

| Directory | Content |
| --- | --- |
| [calculus](calculus/README.md) | Precalculus reference and Calculus I notebooks (SageMath) |

## Key concepts to master

- Classification of PDEs and its link to numerical method choice (elliptic → iterative solvers; hyperbolic → upwinding, characteristics).
- Conservation-law form versus non-conservative form.
- Eigenstructure of the Euler equations and its role in Riemann solvers.
- Condition number and its effect on solver accuracy and convergence.
- Taylor-series derivation of finite difference schemes and their truncation error.

## Computational approach

Derivations are checked numerically wherever possible, such as symbolic differentiation against finite differences, or an eigendecomposition against an analytical result. Julia (`LinearAlgebra`), Python (NumPy, SciPy, SymPy) and C++ (Eigen) are the working tools; see [07](../07-programming-and-computational-tools/README.md).

## Connections

- Provides the language for [02 Physics](../02-physics-and-engineering/README.md) and the algorithms of [03 Computational sciences](../03-computational-sciences/README.md).
- The PDE and tensor material is the direct basis for [04 Fluid dynamics and CFD](../04-fluid-dynamics-and-cfd/README.md).
- Learning paths: [12](../12-courses-and-learning-resources/README.md).

## Suggested references

- G. Strang, *Introduction to Linear Algebra*
- L. N. Trefethen and D. Bau, *Numerical Linear Algebra*
- J. Stewart, *Calculus* (multivariable and vector calculus)
- R. J. LeVeque, *Finite Difference Methods for Ordinary and Partial Differential Equations*
- M. Spivak, *Calculus on Manifolds* (rigorous vector calculus; optional)

## Policy

- Derivations are stored as typeset documents (`.tex`/`.pdf`) or notebooks (`.ipynb`) in a subdirectory with a README, not as separate Markdown notes. Each states its assumptions and notation.
- Write in your own words and cite sources. Do not copy textbook passages, figures or worked solutions.
- Check derivations numerically where possible (symbolic vs finite-difference, analytical vs computed eigenvalues) and say what was checked.
- Exercises from a course or textbook belong with that resource ([12](../12-courses-and-learning-resources/README.md)) or as your own solutions in [09](../09-experiments/README.md), not here.
