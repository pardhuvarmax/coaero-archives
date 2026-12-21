# Mach-6 cylinder bow shock: stand-off and shock curvature

**Repository (code, data scripts, paper PDFs):** <https://github.com/pardhuvarmax/hypersonic-shock-geometry>

Type: **verification and exploration** against Billig's correlation and exact relations, with an independent-code cross-check. Not a paper reproduction. It is the first, deliberately minimal pass of test case T6 of the proposal in [11-research-and-literature/differential-geometric-shock-analysis](../../11-research-and-literature/differential-geometric-shock-analysis/).

The full 20-page report (colour and black-and-white versions, `paper/report_color.pdf` and `paper/report_bw.pdf`), all source code, the run scripts and the complete run log are in the repository above; this file is the summary in this archive's template.

## Videos

Two time-accurate simulations were rendered to 1080p video (the solver runs with one global time step instead of marching to steady state). Click a preview for the full mp4; the previews are GIFs hosted in the repository above.

**Flow, shock and live measurements.** Density, Mach number, numerical schlieren, a nose zoom and the stagnation-line profile, with live histories of the shock stand-off, wall pressure and stagnation curvature against Billig and the exact pitot value. HLLE + van Albada, 192x480 cells, t = 0 to 5.

[![Mach 6 cylinder simulation](https://raw.githubusercontent.com/pardhuvarmax/hypersonic-shock-geometry/main/videos/video_192_preview.gif)](https://github.com/pardhuvarmax/hypersonic-shock-geometry/blob/main/videos/video_192.mp4)

Over the last 20% of the run: wall pressure 46.84 (exact 46.815), stand-off 0.4447 by a simple midpoint crossing (still creeping towards the steady value 0.4468), curvature at l = 0.4 R of 0.442 +- 0.003 (Billig 0.421). A 96x240 version is in the repository.

**Wake damage from shear-wave diffusion.** HLLC with characteristic reconstruction at 96x240, plain against shear diffusion everywhere and sensor-gated (thresholds 2 and 20), compared at equal physical time, with a control curve (HLLC against itself 0.1 time units earlier) to separate damage from the unsteady wake merely moving.

[![Wake damage](https://raw.githubusercontent.com/pardhuvarmax/hypersonic-shock-geometry/main/videos/wake_damage_preview.gif)](https://github.com/pardhuvarmax/hypersonic-shock-geometry/blob/main/videos/wake_damage.mp4)

Mean wake rms density difference to HLLC over t = 4 to 5: 24.3% (diffusion everywhere), 22.2% (sensor t = 2), 1.5% (sensor t = 20), control 0.43%. In front of the body all three differ by 2.1-2.3% (control 0.39%). One resolution and one start-up only; an iteration-count start-up of 600 blew up, so these runs stay first order until t = 1.5.

Five further videos:

**Mach sweep, 4 to 20.** Eleven steady 96x240 runs against Billig. Stand-off is within 2% for M >= 6 and wall pressure matches the pitot value (except unconverged M = 14). Stagnation curvature is 8-25% below Billig for M >= 7; the same estimator on Billig's exact curve returns Billig's value, so the cause is unresolved. Runs at M = 5, 8, 14, 16, 18 did not converge and are marked.

[![Mach sweep](https://raw.githubusercontent.com/pardhuvarmax/hypersonic-shock-geometry/main/videos/mach_sweep_preview.gif)](https://github.com/pardhuvarmax/hypersonic-shock-geometry/blob/main/videos/mach_sweep.mp4)

**Measurement pipeline.** Step-by-step view of how the shock is localised and its curvature estimated from the flow field.

[![Measurement pipeline](https://raw.githubusercontent.com/pardhuvarmax/hypersonic-shock-geometry/main/videos/pipeline_long_hlle_va_preview.gif)](https://github.com/pardhuvarmax/hypersonic-shock-geometry/blob/main/videos/pipeline_long_hlle_va.mp4)

**Noise floor.** Monte Carlo of the curvature estimate under shock-position noise: the noise grows steeply as the smoothing length shrinks (roughly l^(-5/2)).

[![Noise floor](https://raw.githubusercontent.com/pardhuvarmax/hypersonic-shock-geometry/main/videos/noise_floor_preview.gif)](https://github.com/pardhuvarmax/hypersonic-shock-geometry/blob/main/videos/noise_floor.mp4)

**Start-up transient.** Slow-motion impulsive start: stand-off 0.22, 0.30, 0.38, 0.43 at t = 0.25, 0.5, 1, 2; wall pressure falls from about 50 to 46.3.

[![Start-up transient](https://raw.githubusercontent.com/pardhuvarmax/hypersonic-shock-geometry/main/videos/startup_192_preview.gif)](https://github.com/pardhuvarmax/hypersonic-shock-geometry/blob/main/videos/startup_192.mp4)

**Full-plane wake.** Does the inviscid wake go asymmetric? Not through t = 12: rms asymmetry below 0.12%, transverse force at most 2e-7 of the drag, one short burst near t = 9-11. A longer run might differ.

[![Full-plane wake](https://raw.githubusercontent.com/pardhuvarmax/hypersonic-shock-geometry/main/videos/full_wake_preview.gif)](https://github.com/pardhuvarmax/hypersonic-shock-geometry/blob/main/videos/full_wake.mp4)

## 1. Research question

For inviscid Mach-6 flow over a circular cylinder, (a) does a locally written second-order finite-volume solver reproduce the shock stand-off and stagnation state, and (b) can the stagnation curvature of the captured shock be measured accurately enough to compare with Billig's value, and at what smoothing length does the measurement become noise?

## 2. Physical model

Perfect gas, $\gamma = 1.4$, inviscid, steady (reached by pseudo-time marching), $M_\infty = 6$. Non-dimensionalised with the cylinder radius $R$, $\rho_\infty = p_\infty = 1$.

## 3. Governing equations

2D Euler equations. Shock geometry: for a shock $x = X(y)$, $\kappa(y) = X'' / (1 + X'^2)^{3/2}$ and $\kappa_0 = X''(0)$. References: Billig $\Delta/R = 0.386\,e^{4.67/M^2}$, $R_c/R = 1.386\,e^{1.8/(M-1)^{0.75}}$, giving $\Delta/R = 0.4395$ and $\kappa_0 R = 0.4212$ at $M = 6$; normal shock and Rayleigh pitot relations.

## 4. Initial and boundary conditions

Impulsive start from the free stream. Slip wall at $r = 1$; symmetry on $y = 0$ (half plane; the full plane was also tested); free stream on the outer arc for $\theta < 90°$, extrapolation for $\theta > 90°$; outer radius $r_{max} = 4$.

## 5. Numerical approach

Cell-centred FV on a polar O-grid with radial stretching; MUSCL on primitive or characteristic variables; limiters minmod, van Leer, van Albada, superbee; fluxes HLLE (Einfeldt speeds), HLLC, Rusanov; SSP-RK2 with local time stepping, CFL 0.4, 1500 first-order start-up iterations. Shock localisation by an erf fit along the pressure-gradient normal; curvature from a smoothing spline with a physical smoothing length $\ell$ (0.1, 0.2, 0.4 $R$) and 5-fold cross-validation. Independent code: OpenFOAM 14 `shockFluid` (Kurganov flux, minmod). Independent Julia re-measurement of the shock.

## 6. Experimental configuration

Grids $48\times120$, $96\times240$, $192\times480$ ($N_\theta \times N_r$). 80 catalogued runs (limiter, flux, reconstruction, CFL, start-up, grid offset, symmetry, full plane, shear-wave diffusion and shock-sensor variants); no random seeds except a fixed seed (7) in the Monte Carlo noise study. Full list: `results/analysis_table.txt` in the repository. OpenFOAM: minmod only (van Leer and van Albada crash), $96\times240$ and $192\times480$ initialised by `mapFields` from OpenFOAM's own coarser solution, run to $t = 20$.

## 7. Environment

GCC 16.2.1 (`-O3 -fopenmp`), Python 3.15.0 with NumPy 2.5.5, SciPy 1.18.1, Matplotlib 3.11.2, Julia 1.13.5 with CairoMakie, OpenFOAM 14 (openfoam.org), ParaView (`pvpython`), TeX Live 2026 (pdfTeX). Intel Core Ultra 9 275HX, 24 threads (OpenMP, 2 to 6 threads per run).

## 8. Observations

- Stagnation pressure: in-house $46.85$ to $46.99$ and OpenFOAM $46.59$ to $46.84$ on the three grids; exact pitot value $46.815$.
- Stand-off $\Delta/R$: in-house $0.4481$, $0.4474$, $0.4468$ (48, 96, 192); OpenFOAM $0.4489$, $0.4480$, $0.4474$. Billig: $0.4395$.
- Curvature at $\ell = 0.4R$: in-house $0.444$, $0.435$, $[0.429]$; OpenFOAM $0.450$, $0.429$, $0.432$ (bracket: unconverged run). Billig: $0.4212$.
- Curvature at $\ell = 0.1R$ ranges from $0.18$ to $0.66$ across variants at $192\times480$.
- HLLE + van Albada converges at $48\times120$ and $96\times240$ (residual $\sim 10^{-10}$) and does not at $192\times480$ (residual $0.34$ to $0.43$, a bounded limit cycle at the stagnation-line shock). HLLC never converges.
- HLLC has ray-to-ray post-shock plateau jitter of $1.0$ to $1.35\%$ against $0.33$ to $0.61\%$ for HLLE. Diffusing the HLLC shear wave on both face directions brings the near-axis position jitter to the HLLE level ($0.084 \to 0.048\,h$ at $192\times480$).

## 9. Numerical accuracy and error

- Stagnation pressure: $0.07$ to $0.4\%$ from the exact value (in-house), $\le 0.5\%$ (OpenFOAM).
- Stand-off: agrees between the two codes to $\le 0.0008R$ on every grid and sits $1.7$ to $2.2\%$ above Billig in both; grid dependence $0.2\%$.
- Shock shape: rms deviation from Billig's hyperbola over $0 < y < 1.5$ falls from $0.012R$ to $0.005R$; the curvature profile $\kappa(y)$ at $\ell = 0.4R$ matches Billig's analytic profile with rms difference $0.012$ to $0.015$.
- Curvature noise floor: Monte Carlo on a known curve ($\kappa_0 = 0.433$, 1500 draws) gives $0.47 \pm 0.30$ at $\ell = 0.1R$ for $0.12\,h$ position noise and $0.43 \pm 0.15$ for $0.05\,h$; at $\ell = 0.4R$ the spread is $\pm 0.013$ and $\pm 0.005$. Spread scales roughly as $\sigma_x \sqrt{\Delta s}\,\ell^{-5/2}$.
- Convergence order: **not claimed**. Only two converged in-house grids exist; an earlier order estimate was withdrawn.

## 10. Interpretation and limitations

- The $\sim 2\%$ stand-off offset from Billig is shared by two independent codes and is most likely the correlation's own error (inference, not proof).
- Stagnation curvature is $0.43 \pm 0.01$ for $\ell \ge 0.3R$, $\sim 2\%$ above Billig; below $\ell \approx 0.2R$ it is dominated by sub-cell shock-position noise and no localiser or outlier-resistant spline removed it.
- Unexplained: the cause of the $192\times480$ limit cycle (absent in OpenFOAM). CFL, start-up, grid offset, symmetry plane, hybrid dissipation and reconstruction variables were each tested and excluded as a cure.
- The 192×480 runs, all HLLC runs and 73 of 80 catalogued runs are not converged; their curvatures are bracketed and not clean measurements. Wake-damage comparisons at $192\times480$ compare unsteady states.
- The OpenFOAM comparison is not limiter-matched (minmod only) and OpenFOAM's global density still drifts slightly.
- Half-plane symmetry suppresses asymmetric modes; one grid offset was run (the proposal specifies eight); one Mach number.

## Reproduce

In the repository: `gcc -O3 -fopenmp c-src/euler2d.c -lm -o bin/euler2d`, the `scripts/run_*.sh` launchers, `python python-src/analyze_all.py > results/analysis_table.txt`, `julia --project=julia-src julia-src/figures.jl`, `make -C paper`. Solution fields and OpenFOAM cases are not committed; the scripts regenerate them.
