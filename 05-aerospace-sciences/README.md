# 05 · Aerospace Sciences

## Purpose

Apply computational science to aerospace systems. The goal is not an archive of aerospace facts, but an understanding of how aerospace systems are modelled, simulated and investigated.

## Scope

| Area | Scope |
| --- | --- |
| Aerodynamics | Airfoils, wings, lift, drag, flow separation, stall |
| Flight mechanics | Aircraft dynamics, stability and control, equations of motion |
| Orbital mechanics | Two-body and N-body problems, transfers, perturbations, trajectory propagation |
| Rocket propulsion | Chemical propulsion, performance parameters, combustion chambers, nozzle expansion |
| Jet propulsion | Turbojets, turbofans, turboprops, cycle analysis |
| Turbomachinery | Compressors, turbines, rotating flows, blade aerodynamics |
| Electric propulsion | Ion and Hall-effect thrusters, plasma physics |
| Gas dynamics | Compressible flow, shocks, expansion waves |
| Hypersonics | High-enthalpy flow, shock interactions, real-gas effects, aerothermodynamics |
| Aerospace structures | Stress, strain, vibration, structural response |
| Aeroelasticity | Flutter, divergence, coupled aerodynamic and structural behaviour |
| Thermal protection | Re-entry heating, ablation, heat shields, thermal management |
| Extreme environments | High temperature, pressure, radiation and plasma |

## Computational modelling targets

- Rocket nozzles and combustion chambers
- Propellant injection and exhaust plumes
- Turbine blades and compressor stages
- Atmospheric entry and thermal protection
- High-speed vehicles and shock interactions
- Aerospace thermal systems
- Electric propulsion environments
- Trajectory and orbit propagation

## Typical modelling ladder

Each application is approached from simple to complex, with verification at each step:

1. Analytical or 1D model (isentropic nozzle relations, rocket equation, two-body orbit)
2. Reduced-order or quasi-1D numerical model
3. 2D/axisymmetric simulation (for example the [04](../04-fluid-dynamics-and-cfd/README.md) solvers)
4. 3D and/or coupled multiphysics simulation, using HPC where needed ([06](../06-high-performance-computing/README.md))
5. Comparison with published or experimental data ([13](../13-datasets-and-reference/README.md))

## Connections

- Physics: [02](../02-physics-and-engineering/README.md). Fluid models and solvers: [04](../04-fluid-dynamics-and-cfd/README.md).
- Realised as [08 Projects](../08-projects/README.md) and [09 Experiments](../09-experiments/README.md).
- Open questions: [11](../11-research-and-literature/README.md).

## Suggested references

- J. D. Anderson, *Fundamentals of Aerodynamics*
- J. D. Anderson, *Hypersonic and High-Temperature Gas Dynamics*
- G. P. Sutton and O. Biblarz, *Rocket Propulsion Elements*
- J. D. Mattingly, *Elements of Propulsion: Gas Turbines and Rockets*
- H. D. Curtis, *Orbital Mechanics for Engineering Students*
- B. L. Stevens, F. L. Lewis and E. N. Johnson, *Aircraft Control and Simulation*
- D. G. Hull, *Fundamentals of Airplane Flight Mechanics*
- D. M. Goebel and I. Katz, *Fundamentals of Electric Propulsion*

## Policy

- Use only publicly available, openly licensed or self-generated data. Do not add proprietary, export-controlled or confidential vehicle or engine data.
- State the modelling regime and fidelity of every model (analytical, quasi-1D, 2D, 3D, coupled) and its limits.
- A simulation here is a study, not a design or safety qualification. Do not present results as flight- or mission-ready.
- Airfoil, thermodynamic and atmospheric data are kept with provenance in [13](../13-datasets-and-reference/README.md). Cite each source of published performance numbers.
