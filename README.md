# CoAero Archives

A long-term knowledge, learning, simulation and research archive for **computational aerospace and scientific computing**.

CoAero Archives follows one progression:

**Mathematics → Physics → Computational methods → Scientific programming → CFD → Aerospace systems → HPC → Projects → Experiments → Research**

It is a computational workspace as well as a set of notes. It records what was mathematically understood, computationally implemented, experimentally investigated and, where the evidence supports it, scientifically demonstrated.

## Mission

Build the ability to model, simulate and investigate aerospace and fluid-thermal systems computationally. That covers the equations, the numerical methods, the software, the performance engineering and the verification and validation needed to trust the results.

## Focus

- Computational fluid dynamics (incompressible, compressible, turbulent, reacting)
- Numerical methods and scientific computing
- Aerospace propulsion, high-speed flow and hypersonics
- High-performance and GPU computing
- Reproducible computational research

## Primary languages

**Julia**, **C++** and **Python** are first-class languages. They are documented together in [07-programming-and-computational-tools](07-programming-and-computational-tools/README.md) and used side by side in projects, experiments and benchmarks. Fortran is a secondary language, relevant for legacy scientific and HPC codes.

## Navigation

| Directory | Purpose |
| --- | --- |
| [00-overview](00-overview/README.md) | Identity, conventions, reproducibility standards, roadmap |
| [01-mathematics](01-mathematics/README.md) | Mathematical foundations |
| [02-physics-and-engineering](02-physics-and-engineering/README.md) | Physical laws, constitutive relations, transport phenomena |
| [03-computational-sciences](03-computational-sciences/README.md) | Numerical methods, solvers, verification and validation |
| [04-fluid-dynamics-and-cfd](04-fluid-dynamics-and-cfd/README.md) | Fluid mechanics and computational fluid dynamics |
| [05-aerospace-sciences](05-aerospace-sciences/README.md) | Aerospace systems modelled and simulated computationally |
| [06-high-performance-computing](06-high-performance-computing/README.md) | Parallel and accelerated scientific computing |
| [07-programming-and-computational-tools](07-programming-and-computational-tools/README.md) | Languages, libraries, simulation software, infrastructure |
| [08-projects](08-projects/README.md) | Substantial solvers and engineering software |
| [09-experiments](09-experiments/README.md) | Focused, reproducible computational investigations |
| [10-benchmarks-and-performance](10-benchmarks-and-performance/README.md) | Measured performance evaluation |
| [11-research-and-literature](11-research-and-literature/README.md) | Literature, research questions, hypotheses |
| [12-courses-and-learning-resources](12-courses-and-learning-resources/README.md) | Learning paths and trusted resources |
| [13-datasets-and-reference](13-datasets-and-reference/README.md) | Datasets, constants, test cases, provenance |
| [14-visualization-and-analysis](14-visualization-and-analysis/README.md) | Post-processing and scientific visualization |

## How the pieces connect

```
01 Mathematics ─┐
02 Physics ─────┼─► 03 Numerical methods ─► 04 CFD ─► 05 Aerospace
                │            │                 │           │
                │            └──► 06 HPC ◄─────┴───────────┘
                │                  │
07 Languages & tools ──► 08 Projects ──► 09 Experiments ──► 10 Benchmarks
                                              │
12 Learning ─► 11 Research ◄── 13 Data ──────┴──► 14 Visualization
```

Learning material (01–07, 12) feeds implementation (08), investigation (09, 10) and research (11). Reference data (13) and visualization (14) support all of them.

## Scientific principles

- A simulation that runs is not a validated simulation. Verification (solving the equations correctly) and validation (solving the right equations) are kept separate.
- Results are compared with analytical solutions, trusted benchmarks or experimental data where possible.
- Numerical error and convergence behaviour are recorded.
- Assumptions and limitations are stated openly.
- Benchmark numbers, simulation outputs and research findings are never fabricated.
- Published findings, personal interpretation and untested hypotheses are labelled as such.

See [00-overview](00-overview/README.md) for the full conventions.

## Repository rules

- Every directory has exactly one `README.md`, and it is the only Markdown documentation file.
- Directories are added only when real work requires them. Projects and experiments are not created as empty placeholders.
- Large generated data, binaries, build output and caches stay out of Git (see `.gitignore`).

## Long-term direction

1. Foundations and conventions
2. Computational foundations in Julia, C++ and Python
3. Basic physical simulations checked against known solutions
4. Aerospace computation: airfoils, compressible flow, nozzles, propulsion
5. HPC: optimization, GPU, MPI, scaling
6. Research: reproducing published methods and publishing reproducible work

The archive grows through scientific work, not through more folders.

## Status

Stage 1: structure and documentation. No projects, experiments or benchmarks have been added yet.

## Licensing and citation

No license has been chosen yet, so no `LICENSE` file exists. Citation metadata is in [CITATION.cff](CITATION.cff).
