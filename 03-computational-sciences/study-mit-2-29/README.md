# Study log · MIT 2.29 Numerical Fluid Mechanics

My own notes while working through the course, one section per lecture. The course material is third-party (CC BY-NC-SA 4.0) and lives in [12](../../12-courses-and-learning-resources/mit-2-29-numerical-fluid-mechanics/README.md). The notes below are original summaries and exercises, not copies of the slides. Implementations of the methods go in [09](../../09-experiments/README.md) or [08](../../08-projects/README.md), with results labelled verification or validation.

| Lecture | Topic | Status |
| --- | --- | --- |
| [1](#lecture-1-course-introduction) | Course introduction | Read 2026-12-12; self-check questions open |

## Lecture 1: course introduction

Source: [lecture-01.pdf](../../12-courses-and-learning-resources/mit-2-29-numerical-fluid-mechanics/lecture-notes/lecture-01.pdf). Administrative and motivational. No derivations.

**Goals.** Learn the main techniques of numerical fluid mechanics, implement them so that CFD packages are used knowledgeably, and survey modern approaches broadly with pointers for further study.

**Prerequisites.** A fluids or thermal course (2.006, 2.016, 2.20 or 2.25) and 18.075 Advanced Calculus. Both are stored in [12](../../12-courses-and-learning-resources/README.md) (2.25 and 18.075).

**Topic map, in course order.**

1. Numerical basics and MATLAB: errors, condition numbers, root finding
2. Navier-Stokes equations
3. Linear systems, direct and iterative
4. Finite differences for elliptic, parabolic and hyperbolic PDEs; Fourier analysis, error and stability; high-order and compact schemes
5. Finite volumes and time marching
6. Navier-Stokes solvers, grid generation, finite volumes on complex geometries
7. Finite elements, spectral methods, boundary-element and panel methods
8. Turbulent flows, boundary layers, Lagrangian Coherent Structures

**Assessment.** Six homeworks (30%), two quizzes (40%), final project (30%): a method review, a numerical study, or both.

**The equations shown (slide 10).**

- Continuity: ∇·v = 0 (incompressible flow).
- Momentum: ∂v/∂t + (v·∇)v = −(1/ρ)∇p + ν∇²v + g, which reads as acceleration = pressure force + viscous force + body force.
- The convective term (v·∇)v is nonlinear, which is why general solutions need numerical methods.
- Example flows named: lid-driven cavity, flow past a circular cylinder, sudden expansion, pipe flow. The lid-driven cavity is also the OpenFOAM tutorial suggested in [12](../../12-courses-and-learning-resources/README.md).

**Self-check questions.**

1. Which two physical principles do the continuity and momentum equations express?
2. Which term makes the momentum equation nonlinear, and why does that prevent general closed-form solutions?
3. What do the eight topic groups have in common? (Each turns a continuous problem into algebra that a computer can solve.)

**Next:** Lecture 2, numerical errors, condition numbers and root finding.
