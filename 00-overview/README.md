# 00 · Overview

How the CoAero Archives ecosystem is organized and operated. The [root README](../README.md) introduces the repository; this document defines its conventions.

## Identity and scope

CoAero Archives is a computational aerospace and scientific computing archive. Its centre of gravity is the path from governing equations to trustworthy numerical results for fluid, thermal and aerospace systems. It is not a general programming-notes repository and not an archive of aerospace facts. The question behind every entry is: *how can this be modelled, simulated and checked?*

## Ecosystem architecture

| Layer | Directories | Role |
| --- | --- | --- |
| Foundations | [01](../01-mathematics/README.md), [02](../02-physics-and-engineering/README.md) | Mathematics and physical laws |
| Methods | [03](../03-computational-sciences/README.md) | Turning equations into algorithms |
| Domain science | [04](../04-fluid-dynamics-and-cfd/README.md), [05](../05-aerospace-sciences/README.md) | Fluid dynamics, CFD, aerospace applications |
| Computation | [06](../06-high-performance-computing/README.md), [07](../07-programming-and-computational-tools/README.md) | Performance, languages, software |
| Practice | [08](../08-projects/README.md), [09](../09-experiments/README.md), [10](../10-benchmarks-and-performance/README.md) | Solvers, investigations, measurements |
| Knowledge support | [11](../11-research-and-literature/README.md), [12](../12-courses-and-learning-resources/README.md), [13](../13-datasets-and-reference/README.md), [14](../14-visualization-and-analysis/README.md) | Research, learning, data, visualization |

Typical flow: a topic is studied (01–05), implemented (08), probed with a focused experiment (09), measured (10), visualized (14), and, if it raises an open question, taken up as research (11).

## Technology philosophy

- **Julia** for rapid numerical modelling, differential equations and scientific algorithms.
- **C++** for performance-critical solvers, parallel computing and GPU acceleration.
- **Python** for analysis, automation, post-processing and visualization.
- Prefer the same problem implemented in more than one language where that teaches something about accuracy, memory, performance or development effort.
- Use open formats (HDF5, VTK/XDMF, CSV, TOML/YAML/JSON) so tools can be combined.
- Details live in [07](../07-programming-and-computational-tools/README.md).

## Repository conventions

**Documentation**
- Exactly one `README.md` per directory, specific to that directory. It is the only Markdown documentation file.
- Do not add `notes.md`, `concepts.md`, `index.md`, `overview.md`, `tutorial.md`, `report.md`, `documentation.md`, `research-notes.md`, `course-notes.md`, `CHANGELOG.md` or `CONTRIBUTING.md`.
- Use relative links and check them when files move.

**Structure**
- The 16 top-level directories (00–15) are fixed. Add a subdirectory only when real content requires it.
- No empty example projects, empty experiments or placeholder source files.

**Naming**
- Subdirectories use lowercase kebab-case (`lid-driven-cavity`).
- Top-level directories keep their numeric prefix.

**Files**
- Code: `.jl`, `.cpp/.hpp/.h`, `.py`, notebooks as `.ipynb`.
- Configuration: `.toml`, `.yaml`, `.json`. Tables: `.csv`. Datasets: `.h5/.hdf5`.
- Visualization data: `.vtk/.vtu/.vtp/.xdmf`. Meshes: `.msh/.su2/.cgns`. Figures: `.png/.svg/.pdf`.
- Large generated data, binaries, build directories and caches are not committed. Use external storage or Git LFS where versioning is needed.

## Where your own work goes

Domain directories (01–07) document scope; your own work lives in subdirectories created when there is something to put in them, each with one `README.md`.

| Your work | Location | Example |
| --- | --- | --- |
| Derivations and study write-ups | A subdirectory of the matching domain (`01`–`07`), as `.tex`/`.pdf`/`.ipynb` | `03-computational-sciences/finite-volume-derivations/` |
| A focused study, or your solutions to coursework | `09-experiments/<name>/` | `09-experiments/ps3-node-ordering/` |
| Reusable solvers and software | `08-projects/<name>/` | `08-projects/incompressible-cfd-solver/` |
| Measured performance | `10-benchmarks-and-performance/<name>/` | `10-benchmarks-and-performance/julia-cpp-python-heat-solver/` |
| Notes on a paper, reproductions, research questions | `11-research-and-literature/<topic>/` | `11-research-and-literature/lid-driven-cavity-reproduction/` |
| Simulation cases (configuration, run scripts, small results) | `09-experiments/<name>/` for a question, `08-projects/<name>/` inside a solver project | `09-experiments/sod-shock-tube/` |
| Small meshes and geometry (large ones are linked, not stored) | `13-datasets-and-reference/<name>/` with provenance | `13-datasets-and-reference/naca0012-meshes/` |
| Container definitions for reproducible tool environments | `07-programming-and-computational-tools/containers/` | `containers/openfoam.def` |
| Figures and post-processing tools | Next to the result they come from, or `14-visualization-and-analysis/<name>/` | |

Other people's material is kept apart: courses and papers go in `12` and `11`, data in `13`, each with its licence recorded (see [third-party material](../README.md#third-party-material-and-licences)). Keep your own solutions and notes out of third-party directories.

## Reproducibility standard

Any result committed to the repository should record:

- Software, compiler and library versions
- Hardware and operating system
- Simulation parameters, mesh resolution, boundary and initial conditions, numerical schemes
- Random seeds where applicable
- The exact commands used to produce the result
- The measurement procedure, for performance results

## Scientific integrity

Entries are kept in distinct categories, and each is labelled as one of them:

| Category | Meaning |
| --- | --- |
| Learning material | Understanding built from external sources |
| Derivation | Mathematical development, with assumptions stated |
| Implementation | Code that runs |
| Experiment | A specific question, with setup and observations |
| Benchmark | Measured performance, with environment documented |
| Validated result | Numerical evidence compared against a trusted reference |
| Hypothesis | Untested idea |

Rules: never fabricate results, measurements, publications or validation claims; never present a visualization as experimental evidence; keep observations separate from conclusions; record provenance of external data and references.

## Roadmap

| Stage | Goal |
| --- | --- |
| 1 | Foundations: structure, conventions, learning paths |
| 2 | Computational foundations: mathematics, Julia/C++/Python, numerical methods |
| 3 | Physical simulation: flow and heat transfer checked against known solutions |
| 4 | Aerospace computation: airfoils, compressible flow, nozzles, propulsion, high-speed flow |
| 5 | HPC: optimization, GPU, MPI, parallel solvers, scaling |
| 6 | Research: reproducing published methods, original investigations |

The current stage is 1.

## Policy

- **Conventions live here.** Any change to repository conventions is made in this README first, then reflected elsewhere.
- **The 16 top-level directories (00–15) and their numbering are fixed.** Add a subdirectory only when real content needs it; never add a top-level directory without updating this README and the root README.
- **One `README.md` per directory, no other Markdown documentation files.** Check with the maintenance commands in the [root README](../README.md#maintenance-checks).
- **Third-party material is kept apart from original work**, in its own directory with its licence stated, and listed in the root README's third-party table.
- **Never commit** secrets, credentials, personal data, compiled binaries, build output or large generated data.
- **Commit messages** state what changed and why, and never claim results the repository does not contain.
