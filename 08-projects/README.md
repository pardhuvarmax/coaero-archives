# 08 · Projects

## Purpose

Home for substantial computational implementations and engineering software, where knowledge becomes working code. A project develops something reusable, such as a solver or a framework. A focused investigation of a specific question belongs in [09 Experiments](../09-experiments/README.md).

## Status

No projects yet. Directories are created when work begins, never as empty placeholders.

## Candidate project areas

Numerical solver development, CFD solver development, aerodynamic simulation, rocket propulsion simulation, turbomachinery modelling, hypersonic simulation, thermal modelling, multiphysics simulation, GPU-accelerated computing, HPC applications.

Ideas, in no commitment order:

1. Incompressible CFD solver
2. Compressible flow solver
3. Airfoil flow simulation
4. Rocket nozzle simulation
5. Shock-tube solver
6. Heat transfer simulation
7. GPU-accelerated numerical solver
8. Parallel CFD application
9. Turbulence analysis framework
10. Aerospace trajectory simulation

## Layout

One directory per project, named in kebab-case, each with its own `README.md`. Structure is earned by need.

A multi-language project may look like this:

```
incompressible-cfd-solver/
├── README.md
├── julia/ cpp/ python/     # each with a README.md
├── tests/
├── configurations/
├── results/
└── visualization/
```

A small project can be as simple as:

```
rocket-nozzle-simulation/
├── README.md
├── source files
├── configuration files
└── results/
```

Every directory that exists has exactly one `README.md`.

## Project README requirements

- Purpose and scientific question
- Physical system being modelled
- Governing equations
- Assumptions and simplifications
- Numerical methods
- Implementation languages
- Software dependencies and versions
- Execution instructions
- Verification and validation (clearly separated; state what has and has not been checked)
- Results and visualizations
- Limitations and future development

## Standards

- Tests accompany solvers; verification evidence is recorded.
- Results state the configuration that produced them (mesh, schemes, parameters, commands, software versions).
- Large outputs are not committed; document how to regenerate them.
- Performance claims link to [10](../10-benchmarks-and-performance/README.md) rather than appearing unsupported in a project README.

## Connections

Draws on [03](../03-computational-sciences/README.md), [04](../04-fluid-dynamics-and-cfd/README.md), [05](../05-aerospace-sciences/README.md), [06](../06-high-performance-computing/README.md) and [07](../07-programming-and-computational-tools/README.md); analysed with [14](../14-visualization-and-analysis/README.md).
