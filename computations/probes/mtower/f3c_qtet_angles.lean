import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# M_tower front F3c — angles of the Jones–Wenzl q-tetrahedron and the colour-ladder pivots

Probe-side Lean for `computations/probes/mtower/f3c_qtet_angles_probe.py` (T3; epic `qou-mfx2`).

The q-6j recoupling of `V_{k/2} ⊗ V_{1/2} ⊗ V_{1/2}` on total spin `k/2` is a 2×2 reflection with
angle `α_k`; numerically (probe, 2e-71) `cos² α_k = [k]/([2][k+1])` (Racah formula, cited; stated here via the numerators `n_k = qᵏ − q⁻ᵏ`). Given
that value, this file proves the network identities, with `r_k = [k+1]/[k]` the unknot colour-ladder
pivots (input resistances):

* `qint_three_term`: `[2][k+1] − [k] = [k+2]` (symmetric q-integers).
* `tan_sq_eq_pivot_product`: if `c² = [k]/([2][k+1])` then `(1 − c²)/c² = r_k r_{k+1}`, i.e.
  `tan² α_k = r_k r_{k+1}` and the pivot-normalised ladder coupling `1/√(r_k r_{k+1})` is `cot α_k`.
* `sec_sq_eq_pivot`: `1/c² = [2] r_k`.

No `sorry`, no axiom.
-/

namespace QOU.MTowerF3c

/-- Numerator of the symmetric q-integer: `[n] = n_n / n_1`, `n_n = qⁿ − pⁿ`, `p = q⁻¹` (`q p = 1`). -/
def nq (q p : ℝ) (n : ℕ) : ℝ := q ^ n - p ^ n

/-- `[2][k+1] − [k] = [k+2]`, cleared of the common denominator `n_1`:
`n_2 n_{k+1} − n_1 n_k = n_1 n_{k+2}`. -/
theorem qint_three_term (q p : ℝ) (hp : q * p = 1) (k : ℕ) :
    nq q p 2 * nq q p (k + 1) - nq q p 1 * nq q p k = nq q p 1 * nq q p (k + 2) := by
  unfold nq
  linear_combination (q - p) * (q ^ k - p ^ k) * hp

/-- With `cos² α_k = [k]/([2][k+1]) = n_1 n_k/(n_2 n_{k+1})`:
`tan² α_k = (1 − c²)/c² = n_{k+2}/n_k = r_k r_{k+1}` (`r_k = [k+1]/[k] = n_{k+1}/n_k`). -/
theorem tan_sq_eq_pivot_product (q p : ℝ) (hp : q * p = 1) (k : ℕ)
    (h1 : nq q p 1 ≠ 0) (hk : nq q p k ≠ 0) (hk1 : nq q p (k + 1) ≠ 0) (h2 : nq q p 2 ≠ 0) :
    (1 - nq q p 1 * nq q p k / (nq q p 2 * nq q p (k + 1)))
        / (nq q p 1 * nq q p k / (nq q p 2 * nq q p (k + 1)))
      = (nq q p (k + 1) / nq q p k) * (nq q p (k + 2) / nq q p (k + 1)) := by
  have key := qint_three_term q p hp k
  have hden : nq q p 2 * nq q p (k + 1) ≠ 0 := mul_ne_zero h2 hk1
  rw [one_sub_div hden, div_div_div_cancel_right₀ hden, key]
  field_simp

/-- `1/cos² α_k = [2] r_k`: `n_2 n_{k+1}/(n_1 n_k) = (n_2/n_1)(n_{k+1}/n_k)`. -/
theorem sec_sq_eq_pivot (q p : ℝ) (k : ℕ) (h1 : nq q p 1 ≠ 0) (hk : nq q p k ≠ 0) :
    1 / (nq q p 1 * nq q p k / (nq q p 2 * nq q p (k + 1)))
      = (nq q p 2 / nq q p 1) * (nq q p (k + 1) / nq q p k) := by
  field_simp

end QOU.MTowerF3c
