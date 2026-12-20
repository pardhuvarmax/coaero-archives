# Study log · MIT 2.29 Numerical Fluid Mechanics

My own working notes for the course, one directory per lecture. Each lecture directory has a README (notes, worked examples, recorded results, self-check questions, references) and a Jupyter notebook to run and modify. The course material is third-party (CC BY-NC-SA 4.0) and lives in [12](../../12-courses-and-learning-resources/mit-2-29-numerical-fluid-mechanics/README.md). Notes here are original summaries and exercises, not copies of the slides. Larger implementations go in [09](../../09-experiments/README.md) or [08](../../08-projects/README.md). Results are labelled verification or validation.

| Lecture | Topic | Notes and notebook | Status |
| --- | --- | --- | --- |
| 1 | Course introduction, equations to be solved | [lecture-01](lecture-01/README.md) | Notes and notebook done; self-check open |
| 2 | Round-off, truncation, Taylor series, finite differences, error propagation | [lecture-02](lecture-02/README.md) | Notes and notebook done; self-check open |

## Running the notebooks

The environment (Python 3.13, NumPy, SciPy, Matplotlib, JupyterLab) comes from the repository's Nix flake, so there is no Python version or package set to manage by hand.

```
cd <repository root>
nix develop path:.
cd 03-computational-sciences/study-mit-2-29
jupyter lab
```

Open the notebook in the lecture directory and run it top to bottom. The notebooks are committed without outputs. Results quoted in each README were recorded on the date and with the versions stated there. See the [root README](../../README.md#quick-start) for the Nix setup and why `path:.` is used.

## How each lecture is organised

1. Notes: what the lecture teaches, in my own words.
2. Worked examples: short derivations or calculations.
3. Notebook: runnable code with parameters to experiment with, and exercises.
4. Self-check questions and references.

Each entry cites sources and states whether a result is verification or validation.
