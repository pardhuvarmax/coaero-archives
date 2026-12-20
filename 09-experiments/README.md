# 09 · Experiments

## Purpose

Small, focused, reproducible computational investigations. An experiment uses a method, model or solver to answer one specific question. Reusable solvers belong in [08 Projects](../08-projects/README.md).

Example question: *How does grid refinement affect the numerical accuracy of a lid-driven cavity simulation?*

## Status

One experiment so far:

- [hypersonic-shock-geometry](hypersonic-shock-geometry/README.md): Mach-6 cylinder bow-shock stand-off and curvature against Billig's correlation, with an OpenFOAM cross-check. Code and report live in the [separate repository](https://github.com/pardhuvarmax/hypersonic-shock-geometry).

## Candidate topics

- Incompressible flow: lid-driven cavity, Poiseuille flow, Couette flow, Taylor-Green vortex
- Compressible flow: Sod shock tube, normal shock, oblique shock, supersonic nozzle flow
- External flow: airfoil flow, boundary-layer development
- Thermal: heat diffusion, combustion modelling
- Turbulence analysis
- Computing: CPU vs GPU, Julia vs C++ vs Python, MPI scaling

Computing comparisons that produce performance numbers are reported in [10](../10-benchmarks-and-performance/README.md) and follow its measurement rules.

## Layout

```
lid-driven-cavity/
├── README.md
├── implementation files
├── configuration files
└── results/
    └── README.md
```

Each directory that exists has exactly one `README.md`.

## Experiment README requirements

1. Research question
2. Physical model
3. Governing equations
4. Initial and boundary conditions
5. Numerical approach
6. Experimental configuration (mesh, schemes, parameters, seeds)
7. Software and hardware environment (versions, compiler, hardware)
8. Observations (what was measured or seen, without interpretation)
9. Numerical accuracy and error (against analytical or reference solutions; convergence order)
10. Interpretation and limitations

## Rules

- Keep observations separate from conclusions.
- State whether the result is verification, validation or exploration.
- Do not describe a run as validated without quantitative comparison against a trusted reference.
- Provide the exact commands to reproduce the result.
- Reference data and standard cases come from [13](../13-datasets-and-reference/README.md); visualization practice from [14](../14-visualization-and-analysis/README.md).
- Do not commit large raw outputs; document how to regenerate them.

## Connections

Experiments test the methods of [03](../03-computational-sciences/README.md) and [04](../04-fluid-dynamics-and-cfd/README.md), may feed questions to [11](../11-research-and-literature/README.md), and use tools from [07](../07-programming-and-computational-tools/README.md).

## Policy

- One experiment answers one stated question. Create its directory when you run it, never as a placeholder.
- State the exact commands, configuration, seeds and environment needed to reproduce the result.
- Report the numerical error and convergence behaviour. Keep observations separate from conclusions.
- Keep negative, inconclusive and failed runs. Do not select only the favourable cases.
- Commit only small results (CSV, JSON, figures). Large raw output stays out of Git.
- Solutions to external coursework or paper reproductions are labelled as such and cite the source ([11](../11-research-and-literature/README.md), [12](../12-courses-and-learning-resources/README.md)).
