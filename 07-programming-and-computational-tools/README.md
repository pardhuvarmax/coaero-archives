# 07 · Programming and Computational Tools

## Purpose

The programming and software foundation of the ecosystem. **Julia, C++ and Python are the three primary languages and are documented together here**, with no separate per-language directories. Fortran is a secondary language.

## Primary languages

### Julia: numerical experimentation and scientific modelling
- Language fundamentals, multiple dispatch, type system
- Numerical computing and linear algebra (`LinearAlgebra`)
- Differential equations and SciML (`DifferentialEquations.jl`)
- GPU programming (`CUDA.jl`, `KernelAbstractions.jl`)
- Performance: `StaticArrays.jl`, `BenchmarkTools.jl`, profiling
- Package development and environments (`Project.toml`)

### C++: performance-critical solvers
- Modern C++ (C++17/20), RAII, templates
- Memory management and data layout
- Numerical algorithms and libraries (Eigen, PETSc)
- MPI, OpenMP, CUDA, Kokkos
- Performance engineering; build systems (CMake) and testing
- Python bindings and C interfaces

### Python: analysis, automation, visualization
- Fundamentals; NumPy, SciPy, pandas
- Matplotlib, PyVista, Jupyter
- Simulation orchestration and post-processing
- `mpi4py`, `h5py`, GPU libraries
- Virtual environments and dependency pinning

### Fortran (secondary)
Read and interface with legacy scientific and HPC codes, and with BLAS/LAPACK-era libraries.

## Choosing a language

| Task | Julia | C++ | Python |
| --- | --- | --- | --- |
| Linear algebra | `LinearAlgebra` | Eigen | NumPy |
| ODE solving | SciML | numerical libraries | SciPy |
| Solver development | native | native | prototype/reference |
| GPU | `CUDA.jl` | CUDA | GPU libraries |
| Data analysis | `DataFrames.jl` | custom libraries | pandas |
| Visualization | Plots.jl / Makie | VTK | Matplotlib / PyVista |
| Benchmarking | `BenchmarkTools` | Google Benchmark | `timeit` / `pyperf` |

These are defaults, not mandates. The aim of cross-language work is to compare accuracy, memory behaviour, performance, development effort and scalability, with results recorded in [10](../10-benchmarks-and-performance/README.md).

## Interoperability

C-compatible interfaces; Python bindings for C++ (pybind11, nanobind); Julia calling C/C++ (`ccall`, CxxWrap); shared data via HDF5, VTK/XDMF and CSV; common TOML/YAML/JSON configuration so one input drives implementations in all three languages.

## Scientific and engineering libraries

BLAS, LAPACK, Eigen, PETSc, Trilinos, Kokkos, SciML, `CUDA.jl`, mpi4py, HDF5, VTK.

## Simulation and engineering software

| Tool | Use |
| --- | --- |
| OpenFOAM | Finite-volume CFD |
| SU2 | Compressible CFD and adjoint design optimization |
| FEniCS | Finite element PDE solving |
| CalculiX | Structural finite elements |
| Gmsh | Mesh generation |
| ParaView, VisIt | Visualization and post-processing |

## Development infrastructure

Linux and shell scripting; Git/GitHub; GCC and Clang; CMake; Julia package environments; Python virtual environments; debuggers and profilers; a Nix flake at the repository root for the development shell (Python, Julia, C++/Fortran, MPI, Gmsh); containers for reproducible environments (Apptainer definitions for OpenFOAM, Gmsh and SU2 are in [containers](containers/README.md)).

## Conventions

- Pin and record versions (`Project.toml`/`Manifest.toml`, `requirements.txt` or `pyproject.toml`, compiler versions) alongside any result.
- Keep implementations in projects and experiments, not here. This README documents the tools.
- Do not commit compiled binaries or build directories.

## Connections

[03](../03-computational-sciences/README.md) algorithms, [06](../06-high-performance-computing/README.md) parallel programming, [08](../08-projects/README.md) and [09](../09-experiments/README.md) implementations, [14](../14-visualization-and-analysis/README.md) plotting.

## Official documentation

- Julia: <https://docs.julialang.org> · SciML: <https://sciml.ai>
- C++ reference: <https://en.cppreference.com> · CMake: <https://cmake.org/documentation/>
- Python: <https://docs.python.org/3/> · NumPy: <https://numpy.org/doc/> · SciPy: <https://docs.scipy.org/doc/scipy/>
- PETSc: <https://petsc.org> · Kokkos: <https://kokkos.org> · Eigen: <https://eigen.tuxfamily.org>
- ParaView: <https://www.paraview.org> · Gmsh: <https://gmsh.info> · FEniCS: <https://fenicsproject.org>
- HDF5: <https://www.hdfgroup.org> · VTK: <https://vtk.org>

## Policy

- This README documents tools. Implementations live in [08](../08-projects/README.md) and [09](../09-experiments/README.md).
- Pin and record versions of languages, compilers and libraries with every result.
- Do not vendor third-party library source or commit binaries and build directories. Reference dependencies through package managers, and record each dependency's licence when it is added to a project.
- Installation notes belong in this README or the relevant project README, not in scattered scripts without documentation.
- Prefer open-source tools and open formats so work stays reproducible.
