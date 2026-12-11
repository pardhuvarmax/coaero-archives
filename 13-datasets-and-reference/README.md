# 13 · Datasets and Reference

## Purpose

Reusable datasets, reference values and technical information that support verification, validation and analysis.

## Status

No datasets added yet.

## Coverage

| Category | Examples |
| --- | --- |
| Validation and benchmark data | CFD benchmark datasets, experimental validation data, standard test cases |
| Aerodynamic data | Airfoil coordinates and polars, aerodynamic coefficients |
| Flow data | Turbulence datasets, shock-flow data, boundary-layer profiles |
| Properties | Thermodynamic, fluid and material properties; gas tables |
| Constants and standards | Physical constants, standard atmosphere, units and conversions |
| Dimensionless numbers | Definitions and typical ranges (Re, Ma, Pr, Nu, St, ...) |
| Geometry and meshes | Mesh and geometry sources, mesh resources |
| External repositories | Public scientific data repositories |

## Policies

- **Do not commit large datasets.** Keep large data out of Git unless size and licence make that appropriate. Otherwise use external storage or Git LFS.
- **Provenance is mandatory.** For every dataset record: source and URL or DOI, authors, licence, retrieval date, file format, and a SHA-256 checksum.
- **Check licences** before redistributing any data.
- **Reference values are cited**, with the source and its uncertainty where given.
- Prefer open formats: `.csv`, `.json`, `.h5`/`.hdf5`, `.vtk`/`.vtu`/`.xdmf`, `.msh`/`.su2`/`.cgns`.
- Never present generated or synthetic data as measured data.

## Entry layout

One subdirectory per dataset or reference collection, each with a `README.md` giving provenance (above), a description of the contents, units and conventions, and how to retrieve it. Include the retrieval script when data is not stored in Git.

## Example sources to check (verify availability before use)

- NASA Turbulence Modeling Resource: <https://turbmodels.larc.nasa.gov>
- NASA Technical Reports Server: <https://ntrs.nasa.gov>
- Johns Hopkins Turbulence Databases: <https://turbulence.pha.jhu.edu>
- NIST Chemistry WebBook: <https://webbook.nist.gov>
- NIST CODATA fundamental constants: <https://physics.nist.gov/cuu/Constants/>
- UIUC Airfoil Coordinates Database: <https://m-selig.ae.illinois.edu/ads/coord_database.html>

## Connections

Supplies validation data to [09](../09-experiments/README.md) and [08](../08-projects/README.md); physical background in [02](../02-physics-and-engineering/README.md). Visual analysis of data is in [14](../14-visualization-and-analysis/README.md); literature sources in [11](../11-research-and-literature/README.md).

## Policy

- Every dataset entry records source and URL or DOI, authors, licence, retrieval date, format and SHA-256 checksum.
- Check the licence before redistributing. If redistribution is not allowed, commit the retrieval script and checksum, not the data.
- Files over about 10 MB go to external storage or Git LFS, with a retrieval script. Keep small reference tables in Git.
- Never label synthetic, generated or digitized data as measured data. State how digitized data was extracted and its uncertainty.
- No personal or sensitive data.
- Reference values (constants, properties) cite their source and uncertainty. Do not retype values from memory.
