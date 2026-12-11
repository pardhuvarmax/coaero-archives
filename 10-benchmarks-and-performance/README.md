# 10 · Benchmarks and Performance

## Purpose

Measure computational performance rather than assert it. This directory holds benchmark methodology and, once measured, the benchmark results.

## Status

No benchmarks yet. No performance numbers appear in this repository unless they were measured and documented per the rules below.

## Coverage

- Julia vs C++ vs Python implementations
- CPU vs GPU
- Serial vs parallel execution
- MPI and OpenMP scaling
- Strong and weak scaling; parallel efficiency
- Memory usage and memory bandwidth
- Solver throughput
- Numerical accuracy versus runtime
- Mesh-size scaling
- Compilation and runtime overhead (including Julia's first-call compilation)
- GPU kernel performance

## What every benchmark must document

| Item | Detail |
| --- | --- |
| Hardware | CPU model and core count, memory, GPU model, interconnect |
| System | Operating system and kernel, power/frequency settings where relevant |
| Toolchain | Compiler and version, flags, language runtime version |
| Libraries | Names and versions (BLAS, MPI, CUDA, etc.) |
| Problem | Input size, numerical configuration, precision |
| Procedure | Number of repetitions, warm-up, timing method, what is excluded (I/O, compilation) |
| Correctness | Accuracy check that the compared implementations compute the same thing |
| Data | Raw measurements (`.csv` or `.json`) |
| Interpretation | Statistics (for example median and spread) and conclusions kept separate from the raw data |

## Methodology rules

- Compare implementations only after confirming they produce equivalent results within a stated tolerance.
- Report variability, not a single run.
- Use appropriate tools (`BenchmarkTools.jl`, Google Benchmark, `pyperf`/`timeit`) and avoid timing code that the compiler can eliminate.
- Record scaling baselines explicitly: strong scaling fixes problem size; weak scaling fixes work per processor.
- Make comparisons fair. State where an implementation is idiomatic and where it is tuned, and the effort invested in each.
- A benchmark result is valid only for the documented hardware and software.

## Layout

One subdirectory per benchmark study, each with a `README.md` (setup, procedure, results, interpretation), the benchmark code, and raw data files. Generated plots go in the study's `results/`.

## Connections

[06 HPC](../06-high-performance-computing/README.md) explains the performance concepts; [07](../07-programming-and-computational-tools/README.md) lists the tools; [08](../08-projects/README.md) and [09](../09-experiments/README.md) supply the code being measured.

## Suggested references

- G. Hager and G. Wellein, *Introduction to High Performance Computing for Scientists and Engineers*
- T. Hoefler and R. Belli, "Scientific Benchmarking of Parallel Computing Systems", SC15

## Policy

- **No number without raw data.** Every reported figure traces to committed raw measurements (`.csv`/`.json`) and the exact command that produced them.
- Document hardware, OS, compiler, library and runtime versions, input size, repetitions, warm-up and correctness check for every benchmark.
- Compare implementations only after confirming they give equivalent results within a stated tolerance, and state how much tuning effort each received.
- Run on an otherwise idle machine and record power or frequency settings where they matter.
- Results are valid only for the documented environment. Date them and re-run after changes to hardware, compiler or code.
- Never fill a table with estimated or remembered numbers. Leave it empty until measured.
