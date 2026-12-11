# 14 · Visualization and Analysis

## Purpose

Explore, interpret and communicate computational results, and keep the post-processing that produced each figure reproducible.

## Coverage

| Category | Topics |
| --- | --- |
| Fields | Scalar fields, vector fields, pressure, temperature, velocity, density, Mach number |
| Flow structure | Vorticity, streamlines and pathlines, Q-criterion and other vortex identifiers |
| Flow features | Shock visualization (for example density-gradient/schlieren-style plots), boundary layers |
| Turbulence | Spectra, statistics, structure visualization |
| Transient data | Time series, animation of unsteady results |
| Geometry | 3D visualization, slices, isosurfaces, clipping |
| Quantitative analysis | Line probes, profile extraction, integrated quantities, error norms, comparison with reference data |
| Plotting | Publication-quality 1D/2D scientific plots, convergence plots |

## Tools

ParaView, PyVista, VTK, Matplotlib; Makie/Plots.jl in Julia; HDF5/XDMF for data exchange. See [07](../07-programming-and-computational-tools/README.md).

## Practices

- **Document the data source.** Each figure traces to a result file and the script that created it.
- **Script it.** Prefer scripted post-processing (Python, `pvpython`, Julia) over manual GUI steps. If a GUI state is used, save it.
- **Make plots honest.** Label axes with units, state the colour-map range, use perceptually uniform and colour-blind-safe maps, and avoid hidden clipping or smoothing.
- **Quantify.** Pair every contour with a numeric comparison (error norm, profile overlay, convergence plot) where a claim depends on it.
- **Visualization is not validation.** A plausible image does not show a solver is correct. See [03](../03-computational-sciences/README.md) and [04](../04-fluid-dynamics-and-cfd/README.md).
- **Do not present generated figures as experimental evidence.**
- Prefer vector formats (`.svg`, `.pdf`) for plots; `.png` for rasterized fields. Keep large animations and raw fields out of Git.

## Layout

Reusable analysis and plotting scripts live here, with data-specific figures kept next to the experiment or project that produced them ([08](../08-projects/README.md), [09](../09-experiments/README.md)). Subdirectories are added for self-contained toolkits and each carries a `README.md`.

## Connections

Consumes output from [08](../08-projects/README.md) and [09](../09-experiments/README.md) and reference data from [13](../13-datasets-and-reference/README.md); supports performance plots in [10](../10-benchmarks-and-performance/README.md).

## References

- ParaView documentation: <https://docs.paraview.org> · PyVista: <https://docs.pyvista.org> · Matplotlib: <https://matplotlib.org>
- F. Crameri, G. E. Shephard and P. J. Heron, "The misuse of colour in science communication", *Nature Communications* 11, 5444 (2020)

## Policy

- Every figure traces to a result file and the script that produced it. Prefer scripted post-processing over manual GUI steps.
- Commit small figures (`.svg`, `.pdf`, `.png`). Keep large fields, animations and raw output outside Git.
- Do not reproduce figures from papers or books unless the licence allows it. Regenerate them from data with attribution.
- Label every figure as simulation, measurement or schematic. Generated images are never presented as experimental evidence.
- Axes carry units. State colour-map ranges, use perceptually uniform and colour-blind-safe maps, and disclose smoothing, clipping or filtering.
