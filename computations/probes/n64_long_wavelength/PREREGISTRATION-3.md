# N64 preregistration 3: is the bar-symmetry premise (P-bar) forced?

Written 2026-12-13, before any test below was run. Issue #14178, PR #14183.

## Question

The error-order clause of N64 was derived from P-bar: the kinetic generator is a bar-symmetric
Laurent polynomial `f(J)` in the Jucys–Murphy element. Is P-bar forced, and is it what the
error order actually needs?

## Setting

A kinetic generator is `f(J)`, `f` a real Laurent polynomial, `f(1) = 0` (the vacuum has rate 0).
Its rate on a box of content `c` is `f(q^{2c})`. Clear denominators: `g = z^K f`, a polynomial.

## Tests (predictions in brackets)

- **T9 positivity forces second order.** If the rate is nonnegative for every content and every
  real `q > 0` (a contractive heat semigroup, as the corpus has via `bracket_sq_nonneg`), then
  `g ≥ 0` on `z > 0`, and with `g(1) = 0` this forces `(z − 1)² ∣ g`, i.e. no `O(a)` term.
  [Prediction: holds; Lean.]
- **T10 bar symmetry is sufficient, not necessary.** `(J − 1)²` is positive, vanishes at the vacuum,
  and is not bar-symmetric. [Prediction: holds; Lean.] Consequence predicted: P-bar is not forced by
  positivity, and the error order does not need it.
- **T11 bar symmetry from a reflection.** If the action is invariant under an involution acting by
  `J ↦ J⁻¹` (the bar involution), then `f` is bar-symmetric. [Prediction: holds, trivially; it
  reduces P-bar to whichever conjecture supplies that involution, e.g.
  `conj:os-reflection-positivity-from-reeb`.]

## Outcome classes

- T9 holds: the N64 error clause rests on positivity, which the corpus proves; P-bar drops out of it.
- T9 fails: P-bar stays a premise of the error clause.
- T10/T11 settle whether P-bar is itself forced (prediction: no, it is a reduction to the OS
  reflection conjecture).

No measured value enters.
