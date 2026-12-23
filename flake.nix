{
  description = "CoAero Archives: computational aerospace development environment (Python, SageMath, Julia, C++/Fortran, MPI, Gmsh)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forAllSystems =
        f: nixpkgs.lib.genAttrs supportedSystems (system: f system);
    in
    {
      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };

          python = pkgs.python313.withPackages (ps: with ps; [
            numpy
            scipy
            sympy
            pandas
            matplotlib
            h5py
            jupyterlab
            ipykernel
          ]);
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              # Python 3.13 scientific stack and Jupyter
              python

              # SageMath (its Jupyter kernel is registered in shellHook)
              sage

              # Julia
              julia-bin

              # C++ and Fortran toolchain
              gcc
              gfortran
              cmake
              ninja
              gnumake
              pkg-config
              gdb

              # Parallel and I/O libraries
              openmpi
              hdf5

              # Meshing
              gmsh

              git
            ];

            shellHook = ''
              # Keep Jupyter kernels local to this repository. A global
              # ~/.local/share/jupyter/kernels/python3 left by another
              # environment can point at a different Python without
              # ipykernel and shadow the kernel of this shell.
              export JUPYTER_DATA_DIR="$(git rev-parse --show-toplevel 2>/dev/null || pwd)/.jupyter"
              python -m ipykernel install --user --name python3 \
                --display-name "Python 3 (CoAero Nix)" >/dev/null 2>&1

              # SageMath kernel (runs in Sage's own Python environment)
              mkdir -p "$JUPYTER_DATA_DIR/kernels/sagemath"
              cat > "$JUPYTER_DATA_DIR/kernels/sagemath/kernel.json" <<EOF
              {
                "argv": ["${pkgs.sage}/bin/sage", "--python", "-m", "sage.repl.ipython_kernel", "-f", "{connection_file}"],
                "display_name": "SageMath ${pkgs.sage.version}",
                "language": "sage"
              }
              EOF

              echo "CoAero Archives environment ready ($(python --version), system ${system})"
              echo "Python: jupyter lab | Julia: julia | C++: g++, cmake | MPI: mpirun | Mesh: gmsh"
            '';
          };
        });
    };
}
