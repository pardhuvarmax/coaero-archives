# Study log · MIT 2.29 Numerical Fluid Mechanics

My own working notes for the course, one directory per lecture. Each lecture directory has a README (notes, worked examples, recorded results, self-check questions, references) and a Jupyter notebook to run and modify. The course material is third-party (CC BY-NC-SA 4.0) and lives in [12](../../12-courses-and-learning-resources/mit-2-29-numerical-fluid-mechanics/README.md). Notes here are original summaries and exercises, not copies of the slides. Larger implementations go in [09](../../09-experiments/README.md) or [08](../../08-projects/README.md). Results are labelled verification or validation.

| Lecture | Topic | Notes and notebook | Status |
| --- | --- | --- | --- |
| 1 | Course introduction, equations to be solved | [lecture-01](lecture-01/README.md) | Notes and notebook done; self-check open |

## Running the notebooks

```
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
jupyter lab
```

The notebooks are committed without outputs. Run them top to bottom. Results quoted in each README were recorded on the date and with the versions stated there.

## How each lecture is organised

1. Notes: what the lecture teaches, in my own words.
2. Worked examples: short derivations or calculations.
3. Notebook: runnable code with parameters to experiment with, and exercises.
4. Self-check questions and references.

Each entry cites sources and states whether a result is verification or validation.
