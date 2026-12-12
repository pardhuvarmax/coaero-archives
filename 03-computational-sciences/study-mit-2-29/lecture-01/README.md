# Lecture 1 · Course introduction and the equations we will solve

Source: [lecture-01.pdf](../../../12-courses-and-learning-resources/mit-2-29-numerical-fluid-mechanics/lecture-notes/lecture-01.pdf) (MIT OCW 2.29, Spring 2015, CC BY-NC-SA 4.0). Part of the [study log](../README.md).

Run the companion notebook: [lecture-01.ipynb](lecture-01.ipynb) (setup in the [study log](../README.md#running-the-notebooks)).

## Notes

Lecture 1 is administrative and motivational. Its one technical idea is that the flows we care about are governed by the incompressible Navier-Stokes equations, and that these must be solved numerically.

**Goals.** Learn the main techniques of numerical fluid mechanics, implement them yourself so CFD packages are used knowledgeably, and survey modern approaches broadly.

**Prerequisites.** A fluids or thermal course (2.006, 2.016, 2.20 or 2.25) and 18.075 Advanced Calculus. Stored here: [2.25](../../../12-courses-and-learning-resources/mit-2-25-advanced-fluid-mechanics/README.md) and [18.075](../../../12-courses-and-learning-resources/mit-18-075-advanced-calculus-for-engineers/README.md).

**Course map.**

1. Numerical basics and MATLAB: errors, condition numbers, root finding
2. Navier-Stokes equations
3. Linear systems, direct and iterative
4. Finite differences (elliptic, parabolic, hyperbolic); Fourier analysis, error and stability; high-order and compact schemes
5. Finite volumes and time marching
6. Navier-Stokes solvers, grid generation, complex geometries
7. Finite elements, spectral, boundary-element and panel methods
8. Turbulent flows, boundary layers, Lagrangian Coherent Structures

**Assessment.** Six homeworks (30%), two quizzes (40%), final project (30%).

**The equations (slide 10).** For constant density and viscosity:

- Continuity: ∇·v = 0
- Momentum: ∂v/∂t + (v·∇)v = −(1/ρ)∇p + ν∇²v + g (acceleration = pressure force + viscous force + body force)

The convective term (v·∇)v multiplies the unknown by its own derivative. That makes the system nonlinear, and so general closed-form solutions are out of reach.

**Verification versus validation.** Checking that code reproduces an exact solution of the equations is verification. Checking that the equations describe a real flow is validation. This lecture's notebook is verification only.

## Worked examples

**Example 1: Is the Taylor-Green vortex a solution?** Take u = cos x sin y e^(−2νt), v = −sin x cos y e^(−2νt), p = −(ρ/4)(cos 2x + cos 2y) e^(−4νt).

- Continuity: u_x + v_y = −sin x sin y e^(−2νt) + sin x sin y e^(−2νt) = 0.
- x-momentum, term by term at t = 0: u_t = −2ν cos x sin y; u u_x + v u_y = cos x sin y(−sin x sin y) + (−sin x cos y)(cos x cos y) = −sin x cos x (sin²y + cos²y) = −sin x cos x; p_x/ρ = (1/2) sin 2x = sin x cos x; ν∇²u = −2ν cos x sin y. Sum: −2ν cos x sin y − sin x cos x + sin x cos x + 2ν cos x sin y = 0. ✓ (The y-momentum equation works the same way.)

**Example 2: Superposition fails for the convective term.** If L were linear, L(a+b) = L(a) + L(b). For the convective term C(v) = (v·∇)v, C(a+b) = C(a) + C(b) + (a·∇)b + (b·∇)a, so the cross terms spoil it. The Laplacian has no cross terms.

**Example 3: Observed order of accuracy.** If an error behaves like C·h^p, then p ≈ ln(e₁/e₂) / ln(h₁/h₂) for two resolutions. The notebook applies this to the residual.

## Notebook results

Recorded on 2026-12-12 by executing the notebook inside the repository's Nix shell (`nix develop path:.`): Python 3.13.18, numpy 2.5.4, central differences on a periodic grid, ν = 0.05. The same numbers came out of an earlier run with Python 3.15 and numpy 2.5.5. These are verification results only.

| N | max residual of the exact solution | Observed order |
| --- | --- | --- |
| 8 | 1.35e-01 | |
| 16 | 3.80e-02 | 1.83 |
| 32 | 9.77e-03 | 1.96 |
| 64 | 2.46e-03 | 1.99 |
| 128 | 6.16e-04 | 2.00 |
| 256 | 1.54e-04 | 2.00 |

- Taylor-Green divergence at N = 64: 4.7e-15 (round-off). A field that is not divergence-free (u = sin x, v = 0) gives max |div| ≈ 1.
- Energy decay (notebook section 5b, N = 64, ν = 0.5, 0.2, 0.05, 0.01, t from 0 to 10): the grid values of E(t)/E(0) match exp(−4νt) to round-off (max difference 2e-16). The exact fields are only sampled in time, so this checks the formula, not a solver. It becomes the baseline for judging numerical dissipation once time stepping is introduced.
- Superposition test at N = 64: max |C(a+b) − C(a) − C(b)| = 1.99 for the convective term, 1.9e-13 for the Laplacian.

## Self-check

1. Which two physical principles do the continuity and momentum equations express? (Conservation of mass and of momentum.)
2. Which term makes the momentum equation nonlinear, and why does that prevent general closed-form solutions?
3. What do the eight topic groups have in common?
4. What is the difference between verification and validation, and which did the notebook do?

## Exercises (in the notebook, section 7)

1. Change ν and re-run from the cell that defines it (`Run All`). The residual order stays 2 and its size barely changes (ν only enters through the viscous term). The effect of ν is visible in section 5b.
2. Replace central differences by forward differences and explain the observed order.
3. Plot the vorticity of the Taylor-Green field.
4. Check that the kinetic energy decays like e^(−4νt).
5. Write the 1D Burgers analogue and test superposition.

## References

- MIT OpenCourseWare, 2.29 Numerical Fluid Mechanics (Spring 2015), P. F. J. Lermusiaux: <https://ocw.mit.edu/courses/2-29-numerical-fluid-mechanics-spring-2015/>
- J. H. Ferziger and M. Perić, *Computational Methods for Fluid Dynamics* (Springer). The reading list in the course's Lecture 17 refers to its chapter on incompressible Navier-Stokes.
- P. K. Kundu and I. M. Cohen, *Fluid Mechanics* (Academic Press): derivation of the continuity and Navier-Stokes equations.
- G. I. Taylor and A. E. Green, "Mechanism of the production of small eddies from large ones", *Proc. R. Soc. Lond. A* 158, 499-521 (1937): origin of the Taylor-Green vortex.
- P. J. Roache, *Verification and Validation in Computational Science and Engineering*: the verification and validation distinction and observed-order checks.
- Related stored material: [2.25 equations of viscous flow notes](../../../12-courses-and-learning-resources/mit-2-25-advanced-fluid-mechanics/equations-of-viscous-flow/README.md) for the derivation of the equations.

## Next

[Lecture 2](../README.md): numerical errors, condition numbers and root finding.
