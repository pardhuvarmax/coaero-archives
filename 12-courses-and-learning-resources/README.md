# 12 · Courses and Learning Resources

## Purpose

Structured learning paths and trusted external resources, organised to follow the archive's progression.

## Learning paths

| # | Path | Main directories | Outcome |
| --- | --- | --- | --- |
| 1 | Mathematical foundations | [01](../01-mathematics/README.md) | Calculus, linear algebra, vector calculus, ODE/PDE |
| 2 | Scientific programming | [07](../07-programming-and-computational-tools/README.md) | Working fluency in Julia, C++ and Python |
| 3 | Numerical methods | [03](../03-computational-sciences/README.md) | Discretization, stability, solvers, verification |
| 4 | Fluid mechanics | [02](../02-physics-and-engineering/README.md), [04](../04-fluid-dynamics-and-cfd/README.md) | Governing equations and flow physics |
| 5 | CFD | [04](../04-fluid-dynamics-and-cfd/README.md) | Building and validating flow solvers |
| 6 | Aerospace propulsion | [05](../05-aerospace-sciences/README.md) | Nozzles, combustion, turbomachinery |
| 7 | HPC and parallel programming | [06](../06-high-performance-computing/README.md) | OpenMP, MPI, GPU, scaling |
| 8 | Computational research | [11](../11-research-and-literature/README.md) | Reproducing and extending published work |

Paths 1–3 are prerequisites for 4–6; path 2 can proceed in parallel with 1. Path 7 needs working serial solvers from 3–5.

## Resource types to track

University courses, open lecture series, textbooks, official documentation, tutorials, and community resources for Julia, C++, Python, CFD, HPC and GPU programming.

## Entry standard

For each resource record: title, author or institution, URL or ISBN, level, which learning path it serves, and a one-line reason it is worth using. Add resources only after using them or verifying that they exist, and note the date a link was last checked.

## Starting textbooks (by path)

1. G. Strang, *Introduction to Linear Algebra*; J. Stewart, *Calculus*
2. Julia: official manual (<https://docs.julialang.org>); C++: <https://en.cppreference.com>; Python: <https://docs.python.org/3/tutorial/>
3. R. J. LeVeque, *Finite Difference Methods for ODEs and PDEs*; L. N. Trefethen and D. Bau, *Numerical Linear Algebra*
4. F. M. White, *Fluid Mechanics*
5. J. H. Ferziger and M. Perić, *Computational Methods for Fluid Dynamics*; H. K. Versteeg and W. Malalasekera, *An Introduction to CFD*
6. G. P. Sutton and O. Biblarz, *Rocket Propulsion Elements*; J. D. Mattingly, *Elements of Propulsion*
7. G. Hager and G. Wellein, *Introduction to HPC for Scientists and Engineers*; D. B. Kirk and W. W. Hwu, *Programming Massively Parallel Processors*
8. See [11](../11-research-and-literature/README.md)

## Course materials stored in this repository

| Course | Level | Paths | Licence |
| --- | --- | --- | --- |
| [MIT 2.29 Numerical Fluid Mechanics, Spring 2015](mit-2-29-numerical-fluid-mechanics/README.md) (Lermusiaux; 25 lectures, 6 problem sets, 2 quizzes, MATLAB scripts) | Graduate | 3 (numerical methods), 5 (CFD) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 18.01SC Single Variable Calculus, Fall 2010](mit-18-01sc-single-variable-calculus/README.md) (Jerison) | Undergraduate | 1 (mathematics) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 18.02SC Multivariable Calculus, Fall 2010](mit-18-02sc-multivariable-calculus/README.md) (Auroux) | Undergraduate | 1 (mathematics) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 18.03SC Differential Equations, Fall 2011](mit-18-03sc-differential-equations/README.md) (Mattuck, Miller, Orloff, Lewis) | Undergraduate | 1 (mathematics) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 18.06SC Linear Algebra, Fall 2011](mit-18-06sc-linear-algebra/README.md) (Strang) | Undergraduate | 1 (mathematics) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 8.01SC Classical Mechanics, Fall 2016](mit-8-01sc-classical-mechanics/README.md) (Chakrabarty, Dourmashkin et al.) | Undergraduate | 4 (physics foundations) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 18.085 Computational Science and Engineering I, Fall 2008 (Strang)](mit-18-085-computational-science-and-engineering-i/README.md) | Graduate | 1 (mathematics), 3 (numerical methods) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 18.086 Mathematical Methods for Engineers II, Spring 2006 (Strang)](mit-18-086-mathematical-methods-for-engineers-ii/README.md) | Graduate | 1 (mathematics), 3 (numerical methods) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 18.335J Introduction to Numerical Methods, Spring 2019 (Johnson)](mit-18-335j-introduction-to-numerical-methods/README.md) | Graduate | 3 (numerical methods) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 2.06 Fluid Dynamics, Spring 2013 (Varanasi)](mit-2-06-fluid-dynamics/README.md) | Undergraduate | 4 (fluid mechanics) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 2.25 Advanced Fluid Mechanics, Fall 2013 (McKinley)](mit-2-25-advanced-fluid-mechanics/README.md) | Graduate | 4 (fluid mechanics) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 16.100 Aerodynamics, Fall 2005 (Darmofal)](mit-16-100-aerodynamics/README.md) | Undergraduate | 4 (fluid mechanics) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 16.120 Compressible Flow, Spring 2003 (Harris)](mit-16-120-compressible-flow/README.md) | Graduate | 4 (fluid mechanics) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 16.13 Aerodynamics of Viscous Fluids, Fall 2003 (Drela, Merchant)](mit-16-13-aerodynamics-of-viscous-fluids/README.md) | Graduate | 4 (fluid mechanics) | CC BY-NC-SA 4.0, **not** MIT |
| [MIT 8.03SC Physics III: Vibrations and Waves, Fall 2016 (Lee)](mit-8-03sc-vibrations-and-waves/README.md) | Undergraduate | 4 (physics foundations) | CC BY-NC-SA 4.0, **not** MIT |

Third-party course files keep their own licence, which is stated in each course README. The shared licence text is [LICENSE-CC-BY-NC-SA-4.0.txt](LICENSE-CC-BY-NC-SA-4.0.txt). The MIT OCW courses here contain course PDFs only. Videos and transcripts were not stored.

## CFD software learning resources (links only)

Link-only entries. Their licences were not verified for redistribution, so none of this material is stored in the repository. Links last checked 2026-12-11 (HTTP response from the sandbox).

| Resource | Covers | Notes |
| --- | --- | --- |
| [OpenFOAM Foundation resources](https://www.openfoam.org/resources/) | User guide, programmer's guide, tutorials | The software is GPLv3. The documentation licence was not checked |
| [OpenFOAM user guide v11 (cfd.direct)](https://doc.cfd.direct/openfoam/user-guide-v11/) | Version-matched user guide for the `openfoam.def` image | Matches the container version in [07](../07-programming-and-computational-tools/containers/README.md) |
| [cfd.direct OpenFOAM site](https://cfd.direct/openfoam/user-guide/) | Guide and training material | Check their terms before reuse |
| [Ansys Learning, Innovation Courses](https://innovation.ansys.com/public) | Free Ansys Fluent and CFD video courses | Account may be needed. Ansys material is not redistributable. Link only |
| [Ansys training center](https://www.ansys.com/training-center) | Paid and free Ansys training | Link only |
| [SU2 tutorials](https://su2code.github.io/tutorials/home/) | SU2 cases, from laminar flat plate to airfoils | Matches the SU2 image in `containers/` |
| [Gmsh reference manual](https://gmsh.info/doc/texinfo/gmsh.html) | Meshing, `.geo` scripting, Python API | Gmsh is GPL |
| [NASA Turbulence Modeling Resource](https://turbmodels.larc.nasa.gov/) | Verification and validation cases for turbulence models | Not reachable from the sandbox when checked. Verify the link before use |

Suggested order for practice (run in the containers, record results in [09](../09-experiments/README.md)):

1. OpenFOAM lid-driven cavity (`icoFoam`), then `pitzDaily` (`simpleFoam`), from the tutorials bundled in `openfoam.sif`.
2. Gmsh: build a 2D mesh from a `.geo` file and export `.su2`.
3. SU2: an inviscid airfoil or channel case from the SU2 tutorials.
4. Compare against reference data from [13](../13-datasets-and-reference/README.md). Label results verification or validation as described in [04](../04-fluid-dynamics-and-cfd/README.md).

## Documentation hubs

- SciML: <https://docs.sciml.ai> · OpenFOAM: <https://www.openfoam.org> · SU2 tutorials: <https://su2code.github.io/tutorials/home/> · ParaView: <https://docs.paraview.org> · PETSc: <https://petsc.org/release/>

## Progress tracking

Record progress as dated entries in this README (what was completed, what remains). Detailed study notes belong with the relevant topic README, not in separate files.

## Policy

- **Link by default.** Store course files only when their licence permits redistribution (for example MIT OpenCourseWare under CC BY-NC-SA 4.0).
- Each stored course gets its own directory containing its licence text, copyright holder, source URL, retrieval date and a note of any changes, plus a row in the root README's third-party table. Keep it apart from original work.
- Do not store paywalled course content, textbooks, solution manuals, or other people's graded solutions.
- Add a resource to the lists only after using it or verifying it exists, and record when its link was last checked.
- Your own notes and solutions belong in the relevant domain directory or [09](../09-experiments/README.md), not inside a third-party course directory.
