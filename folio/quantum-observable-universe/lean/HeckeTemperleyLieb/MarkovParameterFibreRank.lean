import Mathlib.Tactic

/-!
# QOU.BraidKnot.MarkovParameterFibreRank

The Markov stabilisation parameter `z` and the fibre rank `N` are the same
datum, and the family they range over is never bar-invariant.

## Context

`markov-axioms-primitive` stipulates the Markov parameter `z` in axiom M3
(`τ(x · σₙ) = z · τ(x)`).  Two conventions are live in the corpus:

* **C** — `z = 1/(√q + 1/√q)`, used by ≥ 8 corpus sites and hard-coded in
  binding's Wenzl bridge (`computations/y_lambda_wenzl_bridge.py`).  It is
  *bar-invariant*: `z(q⁻¹) = z(q)`.
* **D** — `z = q³/(q² + 1)`, the Jones / `SU_q(2)` value.  It is *not*.

Separately, the Wenzl bridge's fractional rank condition `X = Qᴺ`
(with `Q = q²`, `X = qz/(1 - Q + qz)`) is equivalent to `z · [N]_q = qᴺ`,
so a choice of `z` *is* a choice of fibre rank.  Convention D is `N = 2`.

## What is proved here

`IsZRank N q z`, that is `z = q^(2N-1)(q² - 1)/(q^(2N) - 1)`, says that `z` is the member of that family at
rank `N`, written without division.  The results are:

* `IsZRank.two` — convention D is exactly rank `2`.
* `IsZRank.bar` — the **bar-covariance law** `z(q⁻¹) = z(q) / q^(2N)`.
* `IsZRank.eq_zero_of_bar_invariant` — hence a bar-invariant parameter vanishes unless
  `q^(2N) - 1` is a zero divisor.

Together these say: *no* fibre rank yields a bar-invariant Markov parameter
whenever `q^(2N) ≠ 1` — in particular at any substrate `q₀ > 1` and any
`N ≥ 1`.  So convention C's bar-invariance and a fibre reading of `z` cannot
both be had, and the choice between them cannot be deferred to a search over
`N`.

This is a statement about the family `qᴺ/[N]_q` only.  It says nothing about
which convention the corpus should adopt, and nothing about a Markov parameter
arising by some other route.

Base ring: a general commutative ring `R` with `q` a unit, per AGENTS §7c — the argument is
purely algebraic.  No ordering, no `Real.sqrt`, no archimedean
hypothesis; those belong on the far side of the substrate wall.

Companion compute:
`computations/markov_z_fibre_rank_bar_covariance_probe.py`
(witness `markov-z-fibre-rank-bar-covariance.witness.json`).
-/

namespace QOU.BraidKnot

variable {R : Type*} [CommRing R]

/-- `z` is the Markov stabilisation parameter at fibre rank `N`:
`z = q^(2N-1)·(q² - 1)/(q^(2N) - 1)`, equivalently `qᴺ/[N]_q`.

Written as `(q^(2N) - 1)·q·z = q^(2N)·(q² - 1)`, which avoids both the division and the
natural-number subtraction in the exponent. -/
def IsZRank (N : ℕ) (q : Rˣ) (z : R) : Prop :=
  ((q : R) ^ (2 * N) - 1) * (q * z) = (q : R) ^ (2 * N) * ((q : R) ^ 2 - 1)

/-- Convention D is rank `2`: `(q² + 1)·z = q³`.  The only hypothesis is that `q² - 1` is not a
zero divisor. -/
theorem IsZRank.two {q : Rˣ} {z : R} (hm : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R)
    (hz : IsZRank 2 q z) : ((q : R) ^ 2 + 1) * z = q ^ 3 := by
  unfold IsZRank at hz
  rw [← sub_eq_zero, ← mul_left_mem_nonZeroDivisors_eq_zero_iff hm]
  linear_combination (↑q⁻¹ : R) * hz
    + (((q : R) ^ 2 - 1) * q ^ 3 - ((q : R) ^ (2 * 2) - 1) * z) * q.mul_inv

/-- **Bar-covariance law.** Replacing `q` by `q⁻¹` rescales the rank-`N`
Markov parameter by `q^(-2N)`: if `z` has rank `N` at `q` and `z'` has rank `N` at `q⁻¹`, then
`q^(2N)·z' = z`.

The whole family is bar-*covariant* of weight `q^(-2N)`; it is bar-invariant
only where `q^(2N) = 1`. -/
theorem IsZRank.bar {N : ℕ} {q : Rˣ} {z z' : R} (hN : (q : R) ^ (2 * N) - 1 ∈ nonZeroDivisors R)
    (hz : IsZRank N q z) (hz' : IsZRank N q⁻¹ z') : (q : R) ^ (2 * N) * z' = z := by
  unfold IsZRank at hz hz'
  have h := q.mul_inv
  have hP : (q : R) ^ (2 * N) * (↑q⁻¹ : R) ^ (2 * N) = 1 := by rw [← mul_pow, h, one_pow]
  generalize (q : R) ^ (2 * N) = Q at *
  generalize (↑q⁻¹ : R) ^ (2 * N) = P at *
  -- `(1 - Q)·q·z' = 1 - q²`, the relation at `q⁻¹` multiplied by `Q·q²`
  have h1 : (1 - Q) * (q * z') = 1 - (q : R) ^ 2 := by
    linear_combination Q * (q : R) ^ 2 * hz'
      + (-(q : R) * z' * (q * ↑q⁻¹) + (q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 - q ^ 2) * hP
      + (-(q : R) * z' + Q * q * z' + (q * ↑q⁻¹ + 1)) * h
  have h2 : (Q - 1) * (Q * z' - z) = 0 := by
    linear_combination (↑q⁻¹ : R) * (-Q * h1 - hz) - (Q - 1) * (Q * z' - z) * h
  exact sub_eq_zero.mp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hN).mp h2)

/-- A bar-invariant rank-`N` Markov parameter vanishes when `q^(2N) - 1` is not a zero divisor.

Contrapositive reading: at any `q` with `q^(2N) ≠ 1` in a domain — in particular any real
substrate `q₀ > 1` at any rank `N ≥ 1` — a nonzero rank-`N` Markov parameter is
**not** bar-invariant.  No fibre rank rescues bar-invariance. -/
theorem IsZRank.eq_zero_of_bar_invariant {N : ℕ} {q : Rˣ} {z : R}
    (hN : (q : R) ^ (2 * N) - 1 ∈ nonZeroDivisors R)
    (hz : IsZRank N q z) (hz' : IsZRank N q⁻¹ z) : z = 0 := by
  rw [← mul_left_mem_nonZeroDivisors_eq_zero_iff hN]
  linear_combination hz.bar hN hz'

end QOU.BraidKnot
