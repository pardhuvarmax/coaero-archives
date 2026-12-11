# 04 · Fluid Dynamics and CFD

## Purpose

The central fluid simulation domain: connect fluid physics, numerical methods, programming and aerospace applications.

## Fluid mechanics

- Fluid properties and continuum assumption
- Conservation of mass, momentum and energy
- Navier-Stokes and Euler equations
- Compressible and incompressible flow
- Laminar and turbulent flow; instability and transition
- Boundary layers, vorticity and circulation
- Internal and external flows
- Shock waves and expansion waves

## CFD methods

| Topic | Contents |
| --- | --- |
| Formulation | Conservative vs primitive variables, non-dimensionalization, closure |
| Spatial discretization | Finite volume, reconstruction, limiters, high-order schemes |
| Temporal discretization | Explicit, implicit, dual time stepping, CFL constraints |
| Pressure-velocity coupling | Projection/fractional-step methods, SIMPLE-family, staggered and collocated grids |
| Fluxes and Riemann solvers | Upwind, Roe, HLL/HLLC, Rusanov, flux-vector splitting |
| Shock capturing | TVD/ENO/WENO schemes, artificial dissipation, entropy fixes |
| Numerical dissipation | Numerical viscosity, dispersion, effect on turbulence |
| Mesh quality and convergence | Skewness, aspect ratio, grid convergence studies |
| Turbulence modelling | RANS, LES and DNS; eddy-viscosity models, wall treatment |
| Multiphase and reacting flow | Interface methods, species transport, combustion coupling |
| Fluid-structure interaction | Coupled aerodynamic and structural response |
| Verification and validation | Manufactured solutions, canonical benchmarks, experimental comparison |

## Applications

Airfoils and wings, nozzle flows, turbomachinery, jet and rocket exhaust, high-speed and hypersonic aerodynamics, thermal-fluid systems. See [05](../05-aerospace-sciences/README.md).

## Canonical validation cases

Lid-driven cavity, Poiseuille and Couette flow, Taylor-Green vortex, Sod shock tube, oblique and normal shocks, flow over a cylinder, flat-plate boundary layer, backward-facing step. Reference data belongs in [13](../13-datasets-and-reference/README.md); runs belong in [09](../09-experiments/README.md).

## Integrity note

A clean-looking contour plot is not evidence of a correct solver. Claims require quantified error against an analytical solution, benchmark or experiment, plus convergence behaviour.

## Tools

OpenFOAM, SU2, ParaView and Gmsh for established workflows; custom solvers in Julia, C++ and Python for learning and research. See [07](../07-programming-and-computational-tools/README.md).

## Connections

- Built on [02 Physics](../02-physics-and-engineering/README.md) and [03 Numerical methods](../03-computational-sciences/README.md).
- Scaled by [06 HPC](../06-high-performance-computing/README.md); implemented in [08 Projects](../08-projects/README.md).
- Post-processing in [14](../14-visualization-and-analysis/README.md).

## Suggested references

- J. H. Ferziger, M. Perić and R. L. Street, *Computational Methods for Fluid Dynamics*
- H. K. Versteeg and W. Malalasekera, *An Introduction to Computational Fluid Dynamics: The Finite Volume Method*
- E. F. Toro, *Riemann Solvers and Numerical Methods for Fluid Dynamics*
- C. Hirsch, *Numerical Computation of Internal and External Flows*
- S. B. Pope, *Turbulent Flows*
- J. D. Anderson, *Computational Fluid Dynamics: The Basics with Applications*
- OpenFOAM: <https://www.openfoam.org> · SU2: <https://su2code.github.io>

## Policy

- A CFD result is reported with quantified error against an analytical solution, benchmark or experiment, plus convergence behaviour. A contour plot alone is not evidence.
- Solvers go in [08](../08-projects/README.md), canonical cases in [09](../09-experiments/README.md), reference data in [13](../13-datasets-and-reference/README.md).
- Record mesh, schemes, turbulence model, boundary conditions and software versions. Commit only small meshes. Document how to regenerate large ones.
- Case files copied or adapted from OpenFOAM, SU2 or other tutorials keep their original licence, noted in their directory.
- Experimental data must be cited to its source. Never present simulation output as measurement.
