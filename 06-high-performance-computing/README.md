# 06 · High-Performance Computing

## Purpose

Study how scientific workloads execute efficiently on modern hardware, so that solvers from [03](../03-computational-sciences/README.md) and [04](../04-fluid-dynamics-and-cfd/README.md) scale to realistic problem sizes.

## Scope

| Area | Topics |
| --- | --- |
| Architecture | CPU pipelines, memory hierarchy, cache behaviour, NUMA, memory bandwidth |
| Single-core performance | Data layout, SIMD/vectorization, roofline model, arithmetic intensity |
| Shared memory | Multithreading, OpenMP, race conditions, false sharing |
| Distributed memory | MPI, point-to-point and collective communication, domain decomposition, halo exchange |
| GPU computing | CUDA, GPU memory model, kernel design, occupancy, host-device transfer |
| Heterogeneous computing | CPU-GPU workflows, portability layers (Kokkos), Julia GPU ecosystem |
| Parallel algorithms | Parallel linear algebra, parallel solvers, multigrid, preconditioning |
| Load balancing | Static and dynamic partitioning, mesh partitioners |
| Scaling analysis | Strong and weak scaling, Amdahl and Gustafson laws, parallel efficiency |
| Profiling | Sampling and tracing profilers, hardware counters, bottleneck identification |
| Cluster operation | Job schedulers, batch workflows, containers, fault tolerance, checkpointing |

## Principles

- Measure first. Profile before optimizing, and optimize the actual bottleneck.
- Get correct results first, then fast ones. Every optimized version is checked against a trusted reference.
- Most CFD kernels are memory-bandwidth bound, so the roofline model is the first analytical tool.
- Communication cost, not arithmetic, usually limits scaling.
- Performance claims belong in [10](../10-benchmarks-and-performance/README.md), with full environment documentation.

## Application areas

Large-scale CFD, turbulence and hypersonic simulation, multiphysics models, large sparse and dense matrix computations, GPU-accelerated solvers, aerospace design optimization.

## Tools

OpenMP, MPI (OpenMPI/MPICH), CUDA, Kokkos, PETSc, Trilinos, mpi4py, CUDA.jl, KernelAbstractions.jl; perf, gprof, Valgrind, NVIDIA Nsight and similar profilers. See [07](../07-programming-and-computational-tools/README.md).

## Connections

- Mathematical basis: [01](../01-mathematics/README.md) (linear algebra), [03](../03-computational-sciences/README.md).
- Measured in [10](../10-benchmarks-and-performance/README.md); exercised by [08 Projects](../08-projects/README.md).

## Suggested references

- J. Hennessy and D. Patterson, *Computer Architecture: A Quantitative Approach*
- G. Hager and G. Wellein, *Introduction to High Performance Computing for Scientists and Engineers*
- P. Pacheco, *An Introduction to Parallel Programming*
- D. B. Kirk and W. W. Hwu, *Programming Massively Parallel Processors*
- MPI Forum: <https://www.mpi-forum.org> · OpenMP: <https://www.openmp.org>
- S. Williams, A. Waterman and D. Patterson, "Roofline: An Insightful Visual Performance Model for Multicore Architectures", *Communications of the ACM* 52(4), 2009

## Policy

- **Correctness before speed.** An optimized or parallel version is checked against a serial reference, with the tolerance stated, before any performance claim.
- Performance numbers appear only in [10](../10-benchmarks-and-performance/README.md) with full environment documentation. This README explains concepts and does not quote unmeasured speedups.
- Do not commit credentials, hostnames, usernames, allocation or account names, or other cluster-identifying details. Keep job scripts generic and document the environment they assume.
- Do not commit profiler traces, core dumps or job output (see `.gitignore`).
