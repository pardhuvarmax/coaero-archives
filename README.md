# CoAero Archives

A long-term, *scientifically honest* archive for **computational aerospace and scientific computing**: mathematics and physics through numerical methods, CFD, aerospace systems and HPC, up to reproducible experiments and research. It is a computational workspace as well as a set of notes: code, configurations, results and their provenance live next to the documentation.

**Progression:** Mathematics → Physics → Computational methods → Scientific programming → CFD → Aerospace systems → HPC → Projects → Experiments → Research.

This is **not** a programming-notes dump and not an archive of aerospace facts. The question behind every entry is: *how can this be modelled, simulated and checked?* At present (Stage 1) the repository contains the structure and documentation only. **No solver, experiment, benchmark or research result exists yet**, and none is claimed.

## Contents

- [Focus](#focus) · [Languages](#languages) · [Repository map](#repository-map) · [Layout](#layout)
- [How the pieces connect](#how-the-pieces-connect) · [Quick start](#quick-start) · [Adding work](#adding-work)
- [Reproducibility](#reproducibility-standard) · [Scientific integrity](#scientific-integrity) · [Data and file conventions](#data-and-file-conventions)
- [Roadmap and status](#roadmap-and-status) · [Maintenance checks](#maintenance-checks) · [Related work](#related-work) · [License and citation](#license-and-citation) · [Third-party material](#third-party-material-and-licences)

## Focus

- **CFD:** incompressible and compressible flow, turbulence (RANS/LES/DNS), shock capturing, solver development.
- **Numerical methods:** FDM/FVM/FEM/spectral discretization, time integration, linear and nonlinear solvers, stability and convergence, verification and validation.
- **Aerospace:** aerodynamics, flight and orbital mechanics, rocket and jet propulsion, turbomachinery, electric propulsion, hypersonics, thermal protection, aeroelasticity.
- **HPC:** SIMD, OpenMP, MPI, CUDA, parallel solvers, strong/weak scaling, profiling.
- **Adjacent areas** (structural mechanics, heat transfer, multiphysics, uncertainty quantification) are covered inside the existing directories, not in new top-level folders.

## Languages

**Julia, C++ and Python are first-class** and are documented together in [07-programming-and-computational-tools](07-programming-and-computational-tools/README.md). There are no per-language top-level directories. Fortran is secondary (legacy and HPC codes).

| Language | Role | Typical ecosystem |
| --- | --- | --- |
| Julia | Numerical experimentation, scientific modelling, differential equations | `LinearAlgebra`, SciML / `DifferentialEquations.jl`, `CUDA.jl`, `KernelAbstractions.jl`, `StaticArrays.jl`, `BenchmarkTools.jl` |
| C++ | Performance-critical solvers, parallel and GPU computing | Eigen, PETSc, Kokkos, MPI, OpenMP, CUDA, HDF5, CMake |
| Python | Analysis, automation, post-processing, visualization | NumPy, SciPy, Matplotlib, pandas, PyVista, mpi4py, h5py, Jupyter |

Cross-language implementations of the *same* problem are a deliberate goal. They are compared for accuracy, memory behaviour, performance, development effort and scalability, and the comparisons are reported only with measured, documented numbers ([10](10-benchmarks-and-performance/README.md)). The tools in these tables are possibilities, not mandates for every project.

## Repository map

| Directory | Scope | Entries today |
| --- | --- | --- |
| [00-overview](00-overview/README.md) | Identity, conventions, reproducibility and integrity standards, roadmap | README |
| [01-mathematics](01-mathematics/README.md) | Calculus, linear algebra, vector/tensor calculus, ODE/PDE, numerical analysis, probability, optimization, Fourier analysis, dimensional analysis | README |
| [02-physics-and-engineering](02-physics-and-engineering/README.md) | Mechanics, thermodynamics, heat transfer, continuum and solid mechanics, combustion, gas dynamics, acoustics, electromagnetism, plasma, multiphysics | README |
| [03-computational-sciences](03-computational-sciences/README.md) | Discretization, time integration, solvers, stability/convergence, meshing, UQ, inverse problems, V&V | README |
| [04-fluid-dynamics-and-cfd](04-fluid-dynamics-and-cfd/README.md) | Navier-Stokes/Euler, pressure-velocity coupling, Riemann solvers, turbulence modelling, multiphase and reacting flow, FSI | README |
| [05-aerospace-sciences](05-aerospace-sciences/README.md) | Aerodynamics, flight and orbital mechanics, propulsion, turbomachinery, hypersonics, structures, thermal protection | README |
| [06-high-performance-computing](06-high-performance-computing/README.md) | Architecture, SIMD, OpenMP, MPI, GPU, domain decomposition, scaling, profiling | README |
| [07-programming-and-computational-tools](07-programming-and-computational-tools/README.md) | Julia, C++, Python, Fortran; libraries; OpenFOAM, SU2, Gmsh, ParaView; infrastructure | README |
| [08-projects](08-projects/README.md) | Substantial solvers and engineering software | README, no projects yet |
| [09-experiments](09-experiments/README.md) | One question per experiment, with reproducibility details | README, 1 experiment ([hypersonic-shock-geometry](09-experiments/hypersonic-shock-geometry/README.md)) |
| [10-benchmarks-and-performance](10-benchmarks-and-performance/README.md) | Measured performance, with full environment documentation | README, no benchmarks yet |
| [11-research-and-literature](11-research-and-literature/README.md) | Literature, research questions, hypotheses, reproduction studies | README |
| [12-courses-and-learning-resources](12-courses-and-learning-resources/README.md) | Eight learning paths and trusted resources | README, six stored MIT OCW courses |
| [13-datasets-and-reference](13-datasets-and-reference/README.md) | Datasets, constants, standard test cases, provenance and checksums | README, no datasets yet |
| [14-visualization-and-analysis](14-visualization-and-analysis/README.md) | Post-processing and scientific visualization | README |
| [15-local](15-local/README.md) | Lecture-video indexes for stored courses; media git-ignored | README, eight course indexes |

## Layout

```
coaero-archives/
├── README.md              this file
├── LICENSE                MIT
├── CITATION.cff           citation metadata
├── .gitignore  .editorconfig
├── 00-overview/ … 14-visualization-and-analysis/     one README.md each
├── 15-local/              video indexes for stored courses (media git-ignored)
```

Rules that keep the structure stable:

- **Sixteen broad top-level directories (00–15), fixed.** New subdirectories appear only when real work needs them.
- **Exactly one `README.md` per directory, and it is the only Markdown documentation file.** No `notes.md`, `concepts.md`, `index.md`, `overview.md`, `tutorial.md`, `report.md`, `documentation.md`, `research-notes.md`, `course-notes.md`, `CHANGELOG.md` or `CONTRIBUTING.md`.
- **No placeholders:** no empty example projects, empty experiments or stub source files.

Planned shape of real work, when it arrives:

```
08-projects/incompressible-cfd-solver/          09-experiments/lid-driven-cavity/
├── README.md                                   ├── README.md
├── julia/  cpp/  python/   (README each)       ├── implementation + configuration files
├── tests/  configurations/                     └── results/
├── results/  visualization/                        └── README.md
```

Only the pieces a project actually needs are created.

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

A topic is studied (01–05), implemented (08), probed with a focused experiment (09), measured (10), visualized (14) and, if it raises an open question, taken up as research (11). Reference data (13) feeds verification and validation throughout.

## Quick start

Reading needs nothing. To work in the repository:

```
git clone git@github.com:pardhuvarmax/coaero-archives.git
cd coaero-archives
```

**Reproducible environment with Nix (recommended).** The root [`flake.nix`](flake.nix) provides Python 3.13 (NumPy, SciPy, SymPy, pandas, Matplotlib, h5py, JupyterLab), SageMath (with a Jupyter kernel), Julia, GCC/gfortran, CMake, Ninja, GDB, Open MPI, HDF5 and Gmsh, with the exact versions pinned in `flake.lock`:

```
nix develop path:.        # enter the shell (flakes enabled)
jupyter lab               # for the study notebooks
```

Use `path:.` rather than a bare `nix develop`: this repository uses SHA-256 Git object format, which Nix's Git fetcher cannot open. With [direnv](https://direnv.net), the root `.envrc` loads the shell automatically when you `cd` into the repository. Run `direnv allow` once to trust it. [nix-direnv](https://github.com/nix-community/nix-direnv) is recommended to cache the environment. OpenFOAM and SU2 are not in the flake. Use the [Apptainer definitions](07-programming-and-computational-tools/containers/README.md). The flake has been tested on x86_64 Linux only (Python, Julia, GCC, gfortran, CMake, Open MPI and Gmsh start, and the Lecture 1 notebook runs). It keeps Jupyter kernels in `.jupyter/` (git-ignored) so a global kernel from another environment cannot shadow the shell's Python. macOS and aarch64 are untested.

Toolchain by language (install what the work at hand requires; every project README records exact versions):

| Need | Tools |
| --- | --- |
| C++ | GCC or Clang with C++17/20, CMake ≥ 3.20 (OpenMP, MPI and CUDA as required) |
| Julia | Julia 1.x; use a project environment (`julia --project`) |
| Python | Python 3.13 and the scientific stack from the Nix flake (`nix develop path:.`) |
| Visualization | ParaView (`pvbatch` for scripted rendering), or PyVista |
| CFD software | OpenFOAM, SU2, Gmsh as needed for a given study |

Start reading at [00-overview](00-overview/README.md), then follow a learning path from [12-courses-and-learning-resources](12-courses-and-learning-resources/README.md).

## Adding work

1. **Choose the right home.** A reusable solver or framework goes in `08-projects/<kebab-case-name>/`. A single question answered with a method goes in `09-experiments/<name>/`. A measurement study goes in `10-benchmarks-and-performance/<name>/`.
2. **Create only the files you have.** Add a `README.md` to every directory you create.
3. **Write the README to the home's template** ([08](08-projects/README.md), [09](09-experiments/README.md), [10](10-benchmarks-and-performance/README.md)): question, physics, equations, assumptions, numerical methods, configuration, environment, verification and validation, results, limitations.
4. **Record how to reproduce:** exact commands, versions, seeds, configuration files.
5. **Keep large output out of Git** and say how to regenerate it.
6. **Run the [maintenance checks](#maintenance-checks)** before committing.

## Reproducibility standard

Any committed result records:

- software, compiler and library versions; hardware and operating system
- simulation parameters, mesh resolution, boundary and initial conditions, numerical schemes
- random seeds where applicable
- the exact execution commands and the measurement procedure

Configurations use `.toml`, `.yaml` or `.json`. Julia projects commit `Project.toml` and, when the exact environment matters, `Manifest.toml` (force-added; see `.gitignore`). Python projects pin dependencies. Where the same problem is solved in several languages, one shared input file should drive all of them.

## Scientific integrity

Entries carry an explicit category, and are never mixed:

| Category | Meaning |
| --- | --- |
| Learning material | Understanding built from external sources |
| Derivation | Mathematical development with stated assumptions |
| Implementation | Code that runs (which is *not* evidence that it is correct) |
| Experiment | One question, setup, observations, error and interpretation |
| Benchmark | Measured performance with the full environment documented |
| Validated result | Numerical evidence compared against a trusted reference |
| Hypothesis | Untested idea |

Principles:

- **Verification and validation are different.** Verification asks whether the equations are solved correctly (order of accuracy, grid convergence, manufactured solutions, conservation checks). Validation asks whether the right equations are solved (comparison with benchmarks or experiment).
- A simulation that runs is not validated, and a good-looking contour plot is not proof of a correct solver.
- Convergence behaviour and numerical error are recorded, not just final fields.
- Assumptions and limitations are stated in the same README as the result.
- **Nothing is fabricated:** no benchmark numbers, simulation outputs, publications or validation claims. Generated visualizations are never presented as experimental evidence.
- Observations are separated from conclusions; published findings, interpretation and hypotheses are labelled differently ([11](11-research-and-literature/README.md)).
- Results are reproducible per recorded environment. Chaotic or order-dependent systems are noted as such.

## Data and file conventions

| Content | Formats |
| --- | --- |
| Source | `.jl` · `.cpp` `.hpp` `.h` · `.py` · `.ipynb` |
| Configuration | `.toml` `.yaml` `.json` |
| Tables, performance measurements | `.csv` `.json` |
| Scientific datasets | `.h5` `.hdf5` |
| Visualization data | `.vtk` `.vtu` `.vtp` `.xdmf` |
| Meshes | `.msh` `.su2` `.cgns` |
| Figures | `.png` `.svg` `.pdf` |

`.gitignore` excludes build directories, compiled binaries, caches, virtual environments, profiler output, simulation scratch and large scientific data formats. Curated small files can be added with `git add -f`, and datasets that need versioning should use external storage or Git LFS. For every external dataset, record source, licence, format, provenance and a SHA-256 checksum ([13](13-datasets-and-reference/README.md)).

## Roadmap and status

| Stage | Goal | Status |
| --- | --- | --- |
| 1 | Foundations: structure, conventions, learning paths | **Current.** Structure and READMEs in place |
| 2 | Computational foundations: mathematics, Julia/C++/Python, numerical methods | Not started |
| 3 | Physical simulation: flow and heat transfer checked against known solutions | Not started |
| 4 | Aerospace computation: airfoils, compressible flow, nozzles, propulsion, high-speed flow | Not started |
| 5 | HPC: optimization, GPU, MPI, parallel solvers, scaling | Not started |
| 6 | Research: reproducing published methods, original reproducible work | Not started |

Candidate first work: lid-driven cavity and Taylor-Green vortex (incompressible verification), Sod shock tube (compressible verification), a 1D quasi-nozzle model, and a Julia/C++/Python comparison of one of them. These are intentions, not results.

Known limitations of the current state:

- All content is documentation. No code has been run, so no accuracy, convergence or performance statement is made anywhere.
- Textbook and documentation references were written from memory and the URLs have not all been opened. Verify before relying on them.
- The MIT license covers the repository's own text and code, **except** the stored MIT OCW course files in `12` (CC BY-NC-SA 4.0; see [Third-party material](#third-party-material-and-licences)). Other third-party datasets, meshes and figures added later keep their original licences, which must be recorded in their READMEs ([13](13-datasets-and-reference/README.md)).
- Directory READMEs describe intended scope. Treat them as the specification that real work must meet.

## Maintenance checks

Run from the repository root:

```
# every tracked directory has exactly one README.md (15-local/<course>/ holds one tracked README.md and git-ignored files)
for d in $(git ls-files | xargs -n1 dirname | sort -u); do
  [ "$(ls "$d" | grep -c '^README.md$')" = 1 ] || echo "README problem: $d"
done

# no Markdown file other than README.md
find . -name '*.md' -not -name README.md -not -path './.git/*'

# relative links resolve
python3 - <<'EOF'
import re, os, glob
for f in glob.glob('**/*.md', recursive=True):
    for m in re.finditer(r'\]\(([^)#]+)(#[^)]*)?\)', open(f).read()):
        t = m.group(1)
        if not t.startswith(('http', 'mailto')) and not os.path.exists(os.path.normpath(os.path.join(os.path.dirname(f), t))):
            print('broken link:', f, '->', t)
EOF
```

All three print nothing when the repository is consistent.

## Related work

[`n-body`](https://doi.org/10.5281/zenodo.24866500) is a separate, completed repository (C++20/OpenMP direct and Barnes-Hut N-body solvers, with a validated accuracy and scaling study). It is not part of this archive, and nothing from it is reproduced here. Its measured results live in its own repository.

## License and citation

**Repository license: MIT** (see [`LICENSE`](LICENSE)). It covers the code, documentation and configuration written for this repository. It does **not** cover third-party material, which is listed in the next section and keeps its own license. Citation metadata is in [`CITATION.cff`](CITATION.cff), which GitHub shows as "Cite this repository". It will gain a version and a DOI once those exist.

## Third-party material and licences

The MIT license above is **excluded** from the following content. Each item's own README states its license, copyright holder and conditions.

| Location | Material | Copyright | License | Conditions in brief |
| --- | --- | --- | --- | --- |
| [12-courses-and-learning-resources/mit-2-29-numerical-fluid-mechanics](12-courses-and-learning-resources/mit-2-29-numerical-fluid-mechanics/README.md) (all subdirectories) | MIT OpenCourseWare 2.29 *Numerical Fluid Mechanics*, Spring 2015 (Prof. Pierre Lermusiaux): 25 lecture PDFs, 6 problem sets, 2 quizzes, MATLAB scripts | © Massachusetts Institute of Technology | [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) ([full text](12-courses-and-learning-resources/LICENSE-CC-BY-NC-SA-4.0.txt)) | Attribution required; **non-commercial use only**; adaptations must be shared under the same license |
| [12-courses-and-learning-resources/mit-18-01sc-single-variable-calculus](12-courses-and-learning-resources/mit-18-01sc-single-variable-calculus/README.md), [mit-18-02sc-multivariable-calculus](12-courses-and-learning-resources/mit-18-02sc-multivariable-calculus/README.md), [mit-18-03sc-differential-equations](12-courses-and-learning-resources/mit-18-03sc-differential-equations/README.md), [mit-18-06sc-linear-algebra](12-courses-and-learning-resources/mit-18-06sc-linear-algebra/README.md), [mit-8-01sc-classical-mechanics](12-courses-and-learning-resources/mit-8-01sc-classical-mechanics/README.md) (all subdirectories) | MIT OpenCourseWare 18.01SC, 18.02SC, 18.03SC, 18.06SC and 8.01SC (2010–2016): course PDFs only (lecture notes, problem sets, exams, solutions, readings); videos and transcripts not included | © Massachusetts Institute of Technology | [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) ([full text](12-courses-and-learning-resources/LICENSE-CC-BY-NC-SA-4.0.txt)) | Attribution required; **non-commercial use only**; adaptations must be shared under the same license |
| [mit-18-085-computational-science-and-engineering-i](12-courses-and-learning-resources/mit-18-085-computational-science-and-engineering-i/README.md), [mit-18-086-mathematical-methods-for-engineers-ii](12-courses-and-learning-resources/mit-18-086-mathematical-methods-for-engineers-ii/README.md), [mit-18-335j-introduction-to-numerical-methods](12-courses-and-learning-resources/mit-18-335j-introduction-to-numerical-methods/README.md), [mit-2-06-fluid-dynamics](12-courses-and-learning-resources/mit-2-06-fluid-dynamics/README.md), [mit-2-25-advanced-fluid-mechanics](12-courses-and-learning-resources/mit-2-25-advanced-fluid-mechanics/README.md), [mit-16-100-aerodynamics](12-courses-and-learning-resources/mit-16-100-aerodynamics/README.md), [mit-16-120-compressible-flow](12-courses-and-learning-resources/mit-16-120-compressible-flow/README.md), [mit-16-13-aerodynamics-of-viscous-fluids](12-courses-and-learning-resources/mit-16-13-aerodynamics-of-viscous-fluids/README.md), [mit-8-03sc-vibrations-and-waves](12-courses-and-learning-resources/mit-8-03sc-vibrations-and-waves/README.md) (all subdirectories) | MIT OpenCourseWare 18.085, 18.086, 18.335J, 2.06, 2.25, 16.100, 16.120, 16.13 and 8.03SC (2003–2019): course PDFs only (lecture notes, problem sets, exams, solutions, readings); videos and transcripts not included | © Massachusetts Institute of Technology | [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) ([full text](12-courses-and-learning-resources/LICENSE-CC-BY-NC-SA-4.0.txt)) | Attribution required; **non-commercial use only**; adaptations must be shared under the same license |

**Excluded parts.** Some figures inside the stored MIT PDFs are marked "All rights reserved ... excluded from our Creative Commons license". A text scan on 2026-12-20 found such notices in 16 of the 2,631 stored PDFs (2.29 lectures 1, 12-15, 18, 21-25 and problem set 5; 16.50 lecture 14; 16.920J problem set 4 solutions; 18.335J lecture 25; the 8.03SC textbook). The licence in this table does not cover those parts. The affected course READMEs list the files. The scan reads text only, so image-only notices are not detected.

Rules for adding third-party files:

- Record the source, copyright holder, license, retrieval date and any changes in the README of the directory that holds them.
- Keep them in their own directory so the license boundary is clear, and do not mix them with MIT-licensed work.
- Check that the license permits redistribution before committing. Where it does not, link to the source instead.
- Because the course material is non-commercial and share-alike, this repository as a whole is not offered for commercial reuse of that directory, even though the rest is MIT.
