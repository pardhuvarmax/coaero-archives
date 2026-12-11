# Containers

[Apptainer](https://apptainer.org) definition files for the CFD toolchain used across the archive: **OpenFOAM**, **Gmsh** and **SU2**. They give a pinned, rebuildable environment so a simulation can be reproduced without installing the tools on the host. `singularity` is the old name of the same program and accepts the same files.

Only the definition files are tracked. Built images (`*.sif`) are git-ignored; rebuild them from the `.def` files.

| File | Software | Version | Source |
| --- | --- | --- | --- |
| [openfoam.def](openfoam.def) | OpenFOAM (OpenFOAM Foundation) with ParaView 5.10 | 11 | Official Docker image `openfoam/openfoam11-paraview510:11` |
| [gmsh.def](gmsh.def) | Gmsh with its Python API | 4.12.1 | Ubuntu 24.04 package archive |
| [su2.def](su2.def) | SU2, MPI enabled, no Python wrapper | 8.0.1 | Built from the `v8.0.1` source tag on Ubuntu 22.04 |

## Build and run

```
apptainer build --fakeroot gmsh.sif gmsh.def          # rootless; drop --fakeroot if you have root
apptainer build --fakeroot su2.sif su2.def
apptainer build --fakeroot openfoam.sif openfoam.def

apptainer run gmsh.sif -2 case.geo -o case.su2 -format su2      # mesh generation
apptainer run su2.sif SU2_CFD config.cfg                        # SU2 solver
apptainer run openfoam.sif blockMesh                            # any OpenFOAM command
mpirun -n 4 apptainer run su2.sif SU2_CFD config.cfg            # MPI: host mpirun, container binary
```

Run from a directory under `$HOME` (or use `--bind`) so case files are visible inside the container. Each image also runs its `%test` section at build time.

## Verification status

Built and smoke-tested on 2026-12-11 on Arch Linux (kernel 7.3.7) with Apptainer 1.6.0 and rootless `--fakeroot` builds.

| Image | What was checked | Result |
| --- | --- | --- |
| gmsh | Build `%test` (version, Python import). Meshed a unit square (142 nodes, 286 elements) | Passed |
| openfoam | Build `%test` (`simpleFoam`, `blockMesh` found). Ran the lid-driven cavity tutorial: `blockMesh`, then the solver to write time directories | Passed |
| su2 | Build `%test` (`SU2_CFD` runs). Ran a 2D Euler uniform-flow channel on a Gmsh-generated `.su2` mesh | Passed, with the MPI setting below |

**These are smoke tests, not validation.** They show that the tools install, start and run a trivial case. The SU2 case only checks that uniform flow is preserved (log10 RMS density residual about −14.8). They say nothing about solver accuracy. Accuracy claims need verification and validation as described in [04](../../04-fluid-dynamics-and-cfd/README.md) and [09](../../09-experiments/README.md).

**Not tested:** GPU use, multi-node MPI, parallel scaling, the SU2 Python wrapper and ParaView's graphical interface. Performance numbers belong in [10](../../10-benchmarks-and-performance/README.md) and require their own measurements.

## Known issues and notes

- **SU2 and Open MPI one-sided communication.** Running `SU2_CFD` in a restricted container environment can abort with `MPI_Win_create: invalid window`. Setting `OMPI_MCA_osc=pt2pt` (passed into the container as `APPTAINERENV_OMPI_MCA_osc=pt2pt`) fixed it on the test machine. Using `OMPI_MCA_osc=^ucx` with `OMPI_MCA_pml=ob1` also worked. The setting is not baked into the image, because it can reduce performance on a real cluster interconnect. On a cluster, use the site's MPI and bind it as its documentation describes.
- **HTTPS apt.** `gmsh.def` and `su2.def` switch apt to HTTPS in `%post` so builds also work where plain HTTP is blocked. They use `buildpack-deps` base images, which ship `curl` and CA certificates.
- **OpenFOAM source.** The OpenFOAM Foundation's apt repository redirects package downloads to plain HTTP (SourceForge), which fails on HTTPS-only networks. The definition uses the Foundation's official Docker image instead.
- **SU2 base image.** SU2 8.0.x bundles a Meson release that needs `distutils`, which Python 3.12 (Ubuntu 24.04) no longer provides. SU2 is therefore built on Ubuntu 22.04.
- **Build directory.** During `apptainer build`, `/tmp` inside the container is shared with the host. `su2.def` builds under `/opt` for that reason.
- **Version drift.** The Gmsh version follows the Ubuntu 24.04 package archive. Pin or build from source if you need an exact version. Docker tags and apt archives can change, so record the image digest (`apptainer inspect`) with any published result.

## Licences of the tools

The definition files in this directory are MIT licensed, like the rest of the repository. The software they install keeps its own licences, which you should check upstream before redistributing built images: OpenFOAM ([openfoam.org](https://openfoam.org)), Gmsh ([gmsh.info](https://gmsh.info)) and SU2 ([su2code.github.io](https://su2code.github.io)).

## Policy

- Commit definition files, not built images or build logs.
- Pin versions explicitly, and update the table above and the verification status when a definition changes.
- Record the exact image used (version and, ideally, the digest) with every simulation result that depends on it.
- Do not claim a container is "tested" beyond what is listed under Verification status.
- Keep simulation cases in [09](../../09-experiments/README.md) or [08](../../08-projects/README.md), and small meshes in [13](../../13-datasets-and-reference/README.md). This directory holds environments only.
