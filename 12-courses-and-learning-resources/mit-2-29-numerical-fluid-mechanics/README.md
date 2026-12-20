# MIT 2.29 · Numerical Fluid Mechanics (Spring 2015, Graduate)

Course materials from MIT OpenCourseWare, taught by Prof. Pierre Lermusiaux (Mechanical Engineering). This is third-party learning material, **not original work of this archive**.

- Course page: <https://ocw.mit.edu/courses/2-29-numerical-fluid-mechanics-spring-2015/>
- Level: graduate. Prerequisites listed by MIT: 18.075 Advanced Calculus for Engineers and one fluid-dynamics course (2.006, 2.06, 2.016, 2.20 or 2.25).
- Language: MATLAB. Julia, C++ or Python re-implementations of the exercises are encouraged in [08](../../08-projects/README.md) and [09](../../09-experiments/README.md).

## Licence and attribution

**Everything in this directory and its subdirectories is licensed under [Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)](https://creativecommons.org/licenses/by-nc-sa/4.0/). It is NOT covered by the repository's MIT licence.**

| Item | Detail |
| --- | --- |
| Licensor / copyright | Massachusetts Institute of Technology, 2015 (instructor: Prof. Pierre Lermusiaux) |
| Licence | CC BY-NC-SA 4.0: [summary](https://creativecommons.org/licenses/by-nc-sa/4.0/), [legal code](https://creativecommons.org/licenses/by-nc-sa/4.0/legalcode). Full text stored here: [LICENSE-CC-BY-NC-SA-4.0.txt](../LICENSE-CC-BY-NC-SA-4.0.txt) (retrieved 2026-12-11 from creativecommons.org) |
| Source of the licence statement | The OCW course site (a Creative Commons link in its footer) and the [MIT OCW terms](https://ocw.mit.edu/terms/) |
| Changes made | Renamed files only (original names in the tables of each subdirectory). No content was edited |
| Endorsement | MIT OpenCourseWare does not endorse this repository |

What the licence requires of anyone reusing these files:

- **Attribution (BY):** credit MIT OpenCourseWare and the instructor, link to the licence, and indicate changes. Suggested credit: *Lermusiaux, Pierre. 2.29 Numerical Fluid Mechanics, Spring 2015. Massachusetts Institute of Technology: MIT OpenCourseWare, https://ocw.mit.edu. License: CC BY-NC-SA 4.0.*
- **NonCommercial (NC):** no commercial use.
- **ShareAlike (SA):** adaptations must be shared under the same licence. Work you derive from these files (for example annotated slides or translated scripts) inherits CC BY-NC-SA 4.0 for the derived parts. Original solutions and code you write yourself are not affected, but keep them outside this directory.

MIT OCW notes that individual items on its site can carry other terms. Check the OCW course page before reusing a specific file outside this repository. The textbooks cited here are not included and remain under their publishers' copyright.

## Contents

| Directory | Contents |
| --- | --- |
| [lecture-notes](lecture-notes/README.md) | 25 lecture slide decks (PDF), with topic index and readings |
| [problem-sets](problem-sets/README.md) | Problem sets 1–6 and supporting MATLAB files |
| [quizzes](quizzes/README.md) | Quiz 1 and Quiz 2 with equation sheets |
| [matlab](matlab/README.md) | Lecture MATLAB scripts (ZIP, as distributed) |

The course also had recitations, a final project and student project presentations, which are not included. Solutions were not published.

## Course outline

1. **Errors and roots (L1–3):** round-off and truncation error, condition numbers, bracketing and open methods.
2. **Linear systems (L4–8):** Gauss elimination, LU, banded and symmetric matrices, Jacobi/Gauss-Seidel/SOR, gradient and Krylov methods.
3. **Finite differences (L8–13):** Taylor-series and polynomial schemes, Fourier error analysis, von Neumann stability, CFL condition, advection schemes (donor cell, FCT, WENO), parabolic problems.
4. **Finite volumes (L14):** the finite volume method.
5. **Time marching (L15–16):** Euler, Runge-Kutta, stiffness, multistep methods.
6. **Navier-Stokes solvers (L16–18):** pressure correction, fractional step, vorticity and artificial-compressibility methods.
7. **Geometry and other methods (L19–22):** grid generation, finite volumes on complex geometries, finite elements (continuous and discontinuous Galerkin), spectral methods, boundary-element and panel methods.
8. **Turbulence (L23–25):** turbulence models and numerical simulation.

- The original OCW download is kept locally in this course's `15-local/mit-2-29-numerical-fluid-mechanics/` directory. It is git-ignored and never committed, so it exists only on machines where it was placed there. This course has no lecture videos in the download.

## How it maps to this archive

| Course topic | Archive directory |
| --- | --- |
| Error analysis, linear solvers, FD/FV/FE/spectral, time marching | [03 Computational sciences](../../03-computational-sciences/README.md) |
| Navier-Stokes solvers, turbulence, boundary-element/panel methods | [04 Fluid dynamics and CFD](../../04-fluid-dynamics-and-cfd/README.md) |
| Calculus, ODE/PDE background | [01 Mathematics](../../01-mathematics/README.md) |

Course path: [Learning path 3 (numerical methods) and 5 (CFD)](../README.md).

## Textbooks cited by the course

Chapra and Canale, *Numerical Methods for Engineers* (7th ed.); Ferziger and Perić, *Computational Methods for Fluid Dynamics* (3rd ed.); Kundu, Cohen and Dowling, *Fluid Mechanics* (6th ed.); White, *Fluid Mechanics* (7th ed.); Lomax, Pulliam and Zingg, *Fundamentals of Computational Fluid Dynamics*; Cebeci et al., *Computational Fluid Dynamics for Engineers*; Versteeg and Malalasekera, *An Introduction to Computational Fluid Dynamics* (2nd ed.); Wendt, *Computational Fluid Dynamics: An Introduction*; Löhner, *Applied Computational Fluid Dynamics Techniques*; Lapidus and Pinder, *Numerical Solution of Partial Differential Equations in Science and Engineering*; Durbin and Medic, *Fluid Dynamics with a Computational Perspective*. Section-level readings per lecture are on the course page.

## Provenance

Obtained as the OCW offline course download (`2.29-spring-2015.zip`, retrieved 2026-12-11). Only the lecture PDFs, assignments, quizzes and MATLAB files were kept. The OCW site scaffolding (HTML, JavaScript, MathJax, images) was left out. ZIP files were checked to contain flat `.m` files with no embedded paths. No checksums of the originals are recorded here.

## Using it

Work through the lectures in order alongside the readings. For each numerical method, reproduce the MATLAB result, then re-implement it in Julia, C++ or Python and compare. Record order-of-accuracy and convergence checks as described in [03](../../03-computational-sciences/README.md). Your own solutions and results belong in [09-experiments](../../09-experiments/README.md), not in this directory.

## Parts not covered by the Creative Commons licence

Some figures, images and text inside these PDFs belong to third parties or students and are marked "All rights reserved. This content is excluded from our Creative Commons license" (see [MIT OCW fair-use notice](https://ocw.mit.edu/help/faq-fair-use/)). The CC BY-NC-SA 4.0 licence above does **not** apply to those parts. A text scan of the stored PDFs found such notices in:

- `lecture-notes/lecture-01.pdf`
- `lecture-notes/lecture-12.pdf`
- `lecture-notes/lecture-13.pdf`
- `lecture-notes/lecture-14.pdf`
- `lecture-notes/lecture-15.pdf`
- `lecture-notes/lecture-18.pdf`
- `lecture-notes/lecture-21.pdf`
- `lecture-notes/lecture-22.pdf`
- `lecture-notes/lecture-23.pdf`
- `lecture-notes/lecture-24.pdf`
- `lecture-notes/lecture-25.pdf`
- `problem-sets/problem-set-5.pdf`

The scan reads only the text layer of the PDFs, so notices that exist only inside images are not detected and other files may also contain excluded material. Remove these files if you need a clean CC BY-NC-SA set.
