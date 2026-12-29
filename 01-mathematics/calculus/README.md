# 01 · Mathematics · Calculus

## Purpose

Build the single- and multivariable calculus needed for physical modelling, truncation-error analysis and the derivation of the governing equations of CFD. The notebooks are written for SageMath and combine theory, derivations, worked examples, graphs, exercises with checked solutions and CFD connections.

## Notebooks

| Notebook | Content | Status |
| --- | --- | --- |
| [PreCalculus.ipynb](PreCalculus.ipynb) | Compact reference: number systems, algebra, exponents and logarithms, functions, trigonometry, coordinate geometry, sequences and series, matrices and vectors, 3D geometry, multivariable functions, calculus preview | Complete |
| [01_Calculus_I.ipynb](01_Calculus_I.ipynb) | Sections 1–5: functions, domain and range, families of functions and their properties, piecewise functions, functions of several variables, transformations, composition, inverse functions; limits (tangent problem, one-sided and infinite limits, limit laws, squeeze theorem, ε–δ definition, limits at infinity); **worked problems** for Sections 1–5: 13 solved problems and a mixed test | Sections 1–5 complete |
| [03_Calculus_III.ipynb](03_Calculus_III.ipynb) | Bridge (derivative, integral, Fundamental Theorem, substitution); partial derivatives, gradient, divergence and curl; double integrals over regions, changing the order, regions between curves; polar coordinates with pipe flow; 13 solved problems, all checked in Sage, and one open challenge (Problem 14) with a self-checking answer | Problem 14 open; triple integrals next |

`PreCalculus.ipynb` is deliberately compact (a reference to look things up in). `01_Calculus_I.ipynb` is a full study notebook. `03_Calculus_III.ipynb` opens with a short bridge on derivatives and integrals, because there is no Calculus II notebook yet, and will grow with the Calculus III topics.

## Planned structure of Calculus I

| Section | Topics | Status |
| --- | --- | --- |
| 1 | Functions: review and fundamentals | Done |
| 2 | Function transformations | Done |
| 3 | Composite functions | Done |
| 4 | Inverse functions | Done |
| 5 | Limits | Done |
| 6 | Continuity | Next |
| 7 | Derivatives: definition and rules | Planned |
| 8 | Applications of derivatives | Planned |
| 9 | Integrals and the Fundamental Theorem of Calculus | Planned |

Calculus II (techniques of integration, sequences and series) will be added here as `02_Calculus_II.ipynb`. Calculus III has started in `03_Calculus_III.ipynb` with vector fields and double integrals; triple integrals and vector calculus come next.

## Notebook structure

Every topic follows the same pattern:

1. Definition
2. Explanation and properties
3. Formulas
4. Worked examples
5. Graphs
6. SageMath experiment
7. Engineering / CFD relevance
8. Exercises, with solutions checked in Sage

## Key concepts to master

- Domain and range as the first question about any function; the three restrictions (denominator, even root, logarithm).
- Reading a graph through transformations $a\,f(b(x-h))+k$.
- Composition and decomposition of functions: the foundation of the chain rule.
- Inverse functions and restricted domains: the foundation of inverse trigonometric functions, logarithms and solving equations.
- Fields $f(x,y,z,t)$: the objects a CFD simulation approximates.
- A limit describes behaviour *near* a point and ignores the value *at* it; both one-sided limits must agree.
- A cancelled factor leaves a **hole** only if it disappears from the denominator completely; otherwise a vertical asymptote remains.
- Squeeze theorem and $\sin x/x\to1$ for oscillating or trigonometric limits; $\varepsilon$–$\delta$ as the rigorous definition.
- Numerical evidence is not proof: slow convergence and round-off (cancellation) both mislead.

## Computational approach

Notebooks run on the SageMath kernel provided by the root Nix flake (`nix develop path:.`, then `jupyter lab`, kernel **SageMath**). Identities and solutions are verified symbolically (`expand`, `simplify_full`, `solve`) or numerically, and results are typeset with `%display latex`. Cells marked `@interact` give live sliders when run; their saved output is a snapshot at the default values.

## Connections

- Part of [01 Mathematics](../README.md); the vector calculus and PDE material there builds directly on these notebooks.
- Provides the language for [02 Physics](../../02-physics-and-engineering/README.md) and the Taylor-series and truncation-error analysis in [03 Computational sciences](../../03-computational-sciences/README.md).
- Fields and their derivatives are the basis of [04 Fluid dynamics and CFD](../../04-fluid-dynamics-and-cfd/README.md).
- Learning paths and course material (e.g. MIT 18.01SC, 18.02SC): [12](../../12-courses-and-learning-resources/README.md).

## Suggested references

- J. Stewart, *Calculus*
- G. B. Thomas et al., *Thomas' Calculus*
- M. Spivak, *Calculus on Manifolds* (rigorous; optional)
- MIT OpenCourseWare 18.01SC Single Variable Calculus

## Policy

- Notebooks state their assumptions and notation; write in your own words and cite sources, without copying textbook passages, figures or worked solutions.
- Check results symbolically or numerically where possible and say what was checked.
- Keep outputs saved in the notebooks (they are study notes). Regenerate them after editing so the saved outputs match the code.
