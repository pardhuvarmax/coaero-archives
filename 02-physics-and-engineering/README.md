# 02 · Physics and Engineering

## Purpose

Understand the physical systems that computational models represent: the governing laws, their assumptions, constitutive relations and the engineering contexts in which they are applied.

## Scope

| Area | Topics |
| --- | --- |
| Classical mechanics | Newtonian and Lagrangian/Hamiltonian mechanics, rigid-body dynamics, vibration |
| Fluid mechanics | Fluid statics and kinematics, conservation laws, viscosity, similarity (detail in [04](../04-fluid-dynamics-and-cfd/README.md)) |
| Thermodynamics | Laws of thermodynamics, equations of state, real and ideal gases, cycles |
| Heat transfer | Conduction, convection, radiation, conjugate heat transfer |
| Continuum mechanics | Stress and strain tensors, balance laws, constitutive modelling |
| Solid mechanics and elasticity | Linear elasticity, beams/plates/shells, failure, fatigue, thermal stress |
| Combustion and chemical kinetics | Reaction rates, flames, equilibrium and finite-rate chemistry |
| Gas dynamics | Isentropic flow, shocks, expansion waves, Fanno and Rayleigh flow |
| Waves and acoustics | Wave equation, acoustic analogy, aeroacoustics |
| Electromagnetism | Maxwell equations, Lorentz force, relevant to electric propulsion |
| Radiation and thermal physics | Radiative transfer, emissivity, high-temperature gas radiation |
| Plasma physics | Ionization, plasma models, magnetohydrodynamics |
| Multiphysics | Fluid-structure, thermo-mechanical, reacting-flow and plasma coupling |

## Key concepts

- Conservation of mass, momentum and energy as the backbone of nearly all models.
- Constitutive relations (Newtonian viscosity, Fourier conduction, Hooke's law, equations of state) close the balance laws. Each carries a validity range.
- Transport phenomena: diffusion, convection, and the dimensionless numbers that rank them (Re, Pr, Pe, Ma, Nu).
- Modelling assumptions (incompressible, inviscid, small strain, ideal gas, local thermodynamic equilibrium) and when they break down.

## Computational relevance

Each physical model should be traced to its mathematical form ([01](../01-mathematics/README.md)), then to a numerical treatment ([03](../03-computational-sciences/README.md)). Analytical solutions (Couette flow, Rayleigh problem, 1D conduction, isentropic nozzle relations) serve as verification targets for solvers in [08](../08-projects/README.md) and [09](../09-experiments/README.md).

## Connections

- Direct input to [04 Fluid dynamics and CFD](../04-fluid-dynamics-and-cfd/README.md) and [05 Aerospace sciences](../05-aerospace-sciences/README.md).
- Physical constants, property data and standard test cases: [13](../13-datasets-and-reference/README.md).

## Suggested references

- F. M. White, *Fluid Mechanics*
- Y. A. Çengel and M. A. Boles, *Thermodynamics: An Engineering Approach*
- F. P. Incropera et al., *Fundamentals of Heat and Mass Transfer*
- J. D. Anderson, *Modern Compressible Flow*
- S. R. Turns, *An Introduction to Combustion*
- L. E. Malvern, *Introduction to the Mechanics of a Continuous Medium*

## Policy

- Emphasis is on physical understanding rather than catalogue completeness. For every model record the governing law, assumptions, constitutive relations and the regime where it applies.
- Property values, constants and standard atmospheres are kept with their sources in [13](../13-datasets-and-reference/README.md), not retyped here from memory.
- Cite the source of every equation, correlation and empirical coefficient. Do not copy textbook text or figures.
- Use only publicly available data. Do not add proprietary or access-restricted engineering data.
