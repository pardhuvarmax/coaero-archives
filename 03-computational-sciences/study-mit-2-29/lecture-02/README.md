# Lecture 2 · Approximation and round-off errors; truncation errors, Taylor series and error analysis

Source: [lecture-02.pdf](../../../12-courses-and-learning-resources/mit-2-29-numerical-fluid-mechanics/lecture-notes/lecture-02.pdf) (MIT OCW 2.29, Spring 2015, CC BY-NC-SA 4.0, 23 slides). Part of the [study log](../README.md). Previous: [Lecture 1](../lecture-01/README.md).

Run the companion notebook: [lecture-02.ipynb](lecture-02.ipynb) (setup in the [study log](../README.md#running-the-notebooks)).

## Notes

**Scope note.** The course calendar lists condition numbers and bracketing methods under Lecture 2, but the slides of this lecture end after error propagation. The condition number first appears on the Lecture 3 slides, so it is deferred to the Lecture 3 entry.

**Error types (review of Lecture 1).** Round-off error comes from representing numbers with finitely many digits and from arithmetic on them. Truncation error comes from approximating an exact mathematical operation by a numerical one (a derivative by a difference, an infinite series by a finite one). Other errors are model, input-data and human errors. With true value x̂ and approximation x̂ₐ: absolute error Eₐ = x̂ − x̂ₐ, relative error εₐ = (x̂ − x̂ₐ)/x̂ₐ. An iteration can stop when the relative change between successive iterates falls below a tolerance εₛ. For n correct significant digits in base 10, Chapra and Canale's criterion is εₛ = 0.5 × 10^(2−n) percent (the slide's formula is garbled in my text extraction, so this is from the textbook, not the slide).

**Floating point.** x = m·b^e. Limited range (overflow, underflow) and limited precision. With t significant digits and rounding, |δx/x| ≤ ε/2 where ε = b^(1−t) is machine epsilon. The relative error is roughly constant, so the absolute error grows with the size of the number.

**Arithmetic operations.** For addition and subtraction, the mantissa of the smaller number is shifted to match the larger exponent, so digits of the smaller number are lost, and when m₁ ± m₂ → 0 the relative error is unbounded (subtractive cancellation). For multiplication and division the relative error stays bounded. The slides' MATLAB `radd.m` simulates an n-digit adder; the notebook re-implements the idea with Python's `decimal` module.

**Digital-arithmetic pitfalls (slide 9).** Many additions of the same small quantity; adding large and small numbers (add from small to large); subtractive cancellation (for example roots of polynomials); smearing, when terms are larger than their sum (alternating series); inner products.

**Recursion (slides 10-16).**
- Heron's device for √a: xₖ₊₁ = ½(xₖ + a/xₖ). Self-correcting, so round-off in one step does not accumulate.
- Horner's scheme: b₀ = a₀, bₖ = aₖ + z·bₖ₋₁, p(z) = bₙ. Uses n multiplications and n additions.
- The order of operations matters: a small but significant term can be destroyed by adding and subtracting nearly equal large numbers; reordering the additions is the remedy.
- Unstable recurrences: forward recurrences for an integral and for spherical Bessel functions amplify round-off. The backward direction (Miller's algorithm for the Bessel case, started well above the target order, N ≈ x + 20 in the slide) is stable.

**Taylor series and finite differences (slides 17-19).** f(xᵢ₊₁) = f(xᵢ) + Δx f′ + Δx²/2! f″ + … + Rₙ with Rₙ = Δx^(n+1)/(n+1)! f^(n+1)(ξ) = O(Δx^(n+1)). Solving for f′ gives the forward difference (first order), the backward difference (first order) and, by subtracting the backward from the forward expansion, the centred difference (second order). The *order* p says how fast the error shrinks when the grid is refined, not how large the error is.

**Error propagation (slides 20-22).** For y = f(x₁, …, xₙ) with small input errors Δxᵢ, Δy ≈ Σ |∂f/∂xᵢ| Δxᵢ (the differential formula). For a product the relative errors add: εᵧ ≈ Σ εᵢ. The lecture also names a statistical (standard-error) formula, which the notebook compares by Monte Carlo.

**Verification versus validation.** Every check in the notebook compares a computed number with an exact or higher-precision reference, or measures an order of accuracy. That is verification only. No physical model is validated.

## Worked examples

**Example 1: why the absolute rounding error grows.** A double has 53 significant bits, so neighbouring numbers near x are about ε·x apart, with ε = 2⁻⁵² ≈ 2.2 × 10⁻¹⁶. Near 1 the spacing is 2.2 × 10⁻¹⁶; near 10⁸ it is 1.5 × 10⁻⁸; near 10¹⁶ it is 2. The relative spacing stays about ε (notebook section 1).

**Example 2: cancellation in a quadratic.** For x² + bx + 1 = 0 with b = 10⁸ the small root is about −10⁻⁸. The naive formula (−b + √(b² − 4))/2 subtracts two numbers of size 10⁸ whose difference is of size 10⁻⁸·2. Each carries an absolute rounding error of about ε·10⁸/2 ≈ 10⁻⁸, as large as the answer. Using the product of the roots (x₁x₂ = 1) and q = −(b + √(b² − 4))/2, x₂ = 1/q avoids the subtraction.

**Example 3: first-order and second-order differences.** Expanding f(x ± h) = f ± h f′ + h²/2 f″ ± h³/6 f‴ + …:
- Forward: [f(x+h) − f(x)]/h = f′ + (h/2) f″ + … → error O(h).
- Centred: [f(x+h) − f(x−h)]/(2h) = f′ + (h²/6) f‴ + … → error O(h²).

**Example 4: the best step size.** The computed difference has truncation error and round-off error. For the forward difference, error ≈ (h/2)|f″| + ε|f|/h, which is smallest near h ≈ √(2ε|f|/|f″|) ≈ 2 × 10⁻⁸ for sin at x = 1. For the centred difference, error ≈ (h²/6)|f‴| + ε|f|/h, smallest near h ≈ (3ε|f|/|f‴|)^(1/3) ≈ 10⁻⁵. The notebook's measured minima, on a grid of powers of ten, are at h = 10⁻⁸ and h = 10⁻⁵.

**Example 5: relative errors add under multiplication.** For y = x₁x₂, Δy = x₂Δx₁ + x₁Δx₂, so Δy/y = Δx₁/x₁ + Δx₂/x₂. The same holds for quotients, with the errors counted in absolute value for the worst case.

## Notebook results

Recorded on 2026-12-20 by executing the notebook in the repository's Nix shell: Python 3.13.18, numpy 2.5.4, scipy 1.18.1. All values below are verification results.

| Check | Result |
| --- | --- |
| float64 and float32 machine epsilon | 2.220e-16 and 1.192e-07; epsilon found by halving equals 2⁻⁵² |
| Spacing of float64 numbers, x = 1e-8, 1, 1e8, 1e16 | 1.65e-24, 2.22e-16, 1.49e-08, 2.0 (relative spacing 1.5e-16 to 2.2e-16) |
| `radd(100, 4.9, n)` for n = 1, 2, 3 | 100, 100, 105 (slide: same) |
| `radd(0.095, -0.03, 1)` and `radd(0.95, -0.3, 1)` | 0.07 and 0.7 here; the slide shows 0.06 and 1, due to MATLAB `round` on floating-point values |
| float32: 100 000 × 1e-5 | 1.0009902 (error 9.9e-4) |
| Σ 1/k², k ≤ 10⁶, float32 | large-to-small error 2.1e-4; small-to-large error 8.2e-8 |
| Small root of x² + 1e8·x + 1 | naive relative error 0.255; stable form 0 (to double precision) |
| Heron, a = 26, 5-digit additions | relative error 3.8e-6 from iteration 5 onward (converged to the 5-digit limit) |
| Integral recurrence y_n, forward | y₁₇ = 0.0572 (reference 0.0528), y₁₈ = −0.0295, y₂₀ = −30.2, y₂₅ = 1.9e+08; backward matches the reference to 8 digits |
| Spherical Bessel, x = 1, forward | j₁₀ = −2.75e-08 (reference 7.12e-11), j₂₀ = −1.3e+07; Miller backward matches the reference |
| Taylor polynomials of sin(1), degree 1 to 9 | errors 1.6e-1, 1.6e-1, 8.1e-3, 8.1e-3, 2.0e-4, 2.0e-4, 2.7e-6, 2.7e-6, 2.5e-8, all below the bound 1/(n+1)! |
| Observed order, h = 10⁻¹ → 10⁻³ | forward 1.004, backward 0.995, centred 2.000 |
| Smallest difference error and its h | forward 3.0e-9 at 1e-8; backward 8.1e-9 at 1e-8; centred 1.1e-11 at 1e-5 |
| Euler for y′ = −y, y(1) error | 1.9e-2 at 10 steps down to 2.9e-4 at 640 steps; observed order 1.00 |
| Error propagation, y = x₁x₂/x₃ = 1.2 | relative errors sum 4.5e-3; worst case 5.4e-3 (Monte Carlo max 5.3e-3); statistical σ 3.23e-3 (Monte Carlo 3.24e-3) |

Horner versus brute force in 4-digit arithmetic (notebook section 5) gave mixed results: for z = 0.9 brute force with high powers first was more accurate than Horner, and for z = −0.9 Horner was more accurate. On this polynomial, Horner is cheaper but not uniformly more accurate.

## Self-check

1. Why does the relative rounding error of a floating-point number stay roughly constant while the absolute error grows with the number?
2. Give two ways to compute the small root of x² + 10⁸x + 1 and say why one loses accuracy.
3. Why is adding the terms of Σ 1/k² from small to large more accurate than from large to small?
4. Why is the forward recurrence yₙ = 1 − n·yₙ₋₁ unstable, while the backward one is stable? By what factor does an error in y₀ grow after n steps?
5. Derive the centred difference from the Taylor expansions and state its order.
6. Explain the U-shaped error curve of a finite difference as h shrinks. Which term dominates on each side of the minimum?
7. For y = x₁x₂/x₃, how do the relative errors of the inputs combine in the worst case?

## Exercises (notebook, section 11)

Heron with fewer digits; Horner versus brute force for other z; Bessel at larger x; other test functions for the differences; the centred second-derivative formula and its best h; dominant error sources.

## References

- MIT OpenCourseWare, 2.29 Numerical Fluid Mechanics (Spring 2015), P. F. J. Lermusiaux: <https://ocw.mit.edu/courses/2-29-numerical-fluid-mechanics-spring-2015/>
- S. C. Chapra and R. P. Canale, *Numerical Methods for Engineers* (McGraw-Hill), chapters 3.1-3.4 and 4.1-4.4: the reading the lecture names.
- J. H. Ferziger and M. Perić, *Computational Methods for Fluid Dynamics* (Springer): chapters 1-2 on errors and discretization.
- D. Goldberg, "What every computer scientist should know about floating-point arithmetic", *ACM Computing Surveys* 23(1), 5-48 (1991).
- N. J. Higham, *Accuracy and Stability of Numerical Algorithms* (SIAM): rounding errors, summation order, cancellation and the quadratic formula.
- IEEE 754 standard for floating-point arithmetic.
- Python `decimal` and NumPy `finfo` documentation, used in the notebook.

I cited these from memory and did not check page or chapter numbers beyond the reading list on the slides.

## Next

[Lecture 3](../README.md): root finding (bisection, false position, fixed-point, Newton-Raphson, secant), systems of equations, and the condition number.
