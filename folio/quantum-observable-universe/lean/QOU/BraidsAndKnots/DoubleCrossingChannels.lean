import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The double crossing of `V` round `V_n`: channel values for every `n`

Work in a commutative ring `R` with a unit `q` (inverse `qi`, `q * qi = 1`).
Pass one strand `V` once round `V_n` (the double crossing, i.e. the monodromy
`c_{V,V_n} ∘ c_{V_n,V}`) at the scale `r² q = 1`. It acts as a scalar on each of
the two channels of `V_n ⊗ V`: `q ^ n` on `V_{n+1}` and `qi ^ (n+2)` on `V_{n-1}`.
These are the ribbon values `θ_{n±1} / (θ_n θ_1)` with `2·log_q θ_m = m(m+2)`;
`twist_exponent_up` and `twist_exponent_down` check that bookkeeping.

This file proves three facts, each for every `n`:

* `channel_product`: the product of the two channel values, each counted once,
  is `qi ^ 2`, whatever `n` is.
* `fibre_det_eq_one`: on the fibre, with channel dimensions `n + 2` and `n`,
  the determinant is `1`. So a determinant on fibres gives no power of `q`.
* `closed_double_crossing`: `q^n·[n+2] + qi^(n+2)·[n] = [2n+2]`, written with the
  factor `q − qi` cleared. This is the trace of the double crossing before
  normalisation.

None of this derives a coupling constant. Which of these quantities, if any,
enters a coupling is not settled here
(`docs/audits/2027-01-02-cusp-cells-nine-ten.md`, bean `qou-vwl3`).
-/

namespace QOU.BraidsAndKnots.DoubleCrossingChannels

variable {R : Type*} [CommRing R]

/-- Twice the ribbon exponent: `(n+1)(n+3) − n(n+2) − 1·3 = 2n`. -/
theorem twist_exponent_up (n : ℤ) :
    (n + 1) * (n + 3) - n * (n + 2) - 3 = 2 * n := by ring

/-- Twice the ribbon exponent: `(n−1)(n+1) − n(n+2) − 1·3 = −2(n+2)`. -/
theorem twist_exponent_down (n : ℤ) :
    (n - 1) * (n + 1) - n * (n + 2) - 3 = -2 * (n + 2) := by ring

/-- Product of the two channel values, each counted once: `q^n · qi^(n+2) = qi^2`,
for every `n`. -/
theorem channel_product (q qi : R) (h : q * qi = 1) (n : ℕ) :
    q ^ n * qi ^ (n + 2) = qi ^ 2 := by
  rw [pow_add, ← mul_assoc, ← mul_pow, h, one_pow, one_mul]

/-- Single crossing: the two channel values `q^(n/2)` and `−qi^((n+2)/2)` multiply
to `−qi`. Stated with a square root `s` of `q` (`s * si = 1`), for every `n`. -/
theorem single_crossing_product (s si : R) (h : s * si = 1) (n : ℕ) :
    s ^ n * (-(si ^ (n + 2))) = -(si ^ 2) := by
  rw [mul_neg, pow_add, ← mul_assoc, ← mul_pow, h, one_pow, one_mul]

/-- The determinant on the fibre `V_n ⊗ V`, with channels of dimensions `n+2`
(value `q^n`) and `n` (value `qi^(n+2)`), is `1` for every `n`. -/
theorem fibre_det_eq_one (q qi : R) (h : q * qi = 1) (n : ℕ) :
    (q ^ n) ^ (n + 2) * (qi ^ (n + 2)) ^ n = 1 := by
  rw [← pow_mul, ← pow_mul, mul_comm n (n + 2), pow_mul, pow_mul, ← mul_pow,
    ← mul_pow q qi (n + 2), h, one_pow, one_pow]

/-- Closed double crossing before normalisation, with `q − qi` cleared:
`q^n (q^(n+2) − qi^(n+2)) + qi^(n+2) (q^n − qi^n) = q^(2n+2) − qi^(2n+2)`,
i.e. `q^n [n+2] + qi^(n+2) [n] = [2n+2]`. The cross terms cancel outright, so
this needs no relation between `q` and `qi`. -/
theorem closed_double_crossing (q qi : R) (n : ℕ) :
    q ^ n * (q ^ (n + 2) - qi ^ (n + 2)) + qi ^ (n + 2) * (q ^ n - qi ^ n)
      = q ^ (2 * n + 2) - qi ^ (2 * n + 2) := by
  have e1 : q ^ n * q ^ (n + 2) = q ^ (2 * n + 2) := by rw [← pow_add]; ring_nf
  have e2 : qi ^ (n + 2) * qi ^ n = qi ^ (2 * n + 2) := by rw [← pow_add]; ring_nf
  linear_combination e1 - e2

end QOU.BraidsAndKnots.DoubleCrossingChannels
