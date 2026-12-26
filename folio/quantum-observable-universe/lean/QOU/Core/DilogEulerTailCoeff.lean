import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic

/-!
# The Lambert coefficients of the Euler tail, over an ordered field

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.DilogPartBEulerTail`**
(per-theorem transcendental strangler, milestone `qou-tnz0`, bean `qou-tnz8`;
`skills/local/qou-lean-rules.md` §7e). Names and namespace are kept; that module imports
this one, so importers are unchanged. The statements were over `ℝ`; they hold over any
linearly ordered field, by the geometric sum `1 − pʲ = (1 − p) Σ_{i<j} pⁱ`.

* `euler_tail_coeff_le`: `(1 − p) pʲ / (1 − pʲ) ≤ 1/j` for `0 < p < 1`, `j ≥ 1`;
* `euler_tail_coeff_nonneg`: the coefficient is nonnegative.

No `sorry`, no axiom, no analysis.
-/

namespace QPochhammer

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **V1 — Euler-tail coefficient uniform bound.**  For `0 < p < 1` and `j ≥ 1`,
    `(1−p)·pʲ/(1−pʲ) ≤ 1/j`.  Together with `euler_tail_coeff_limit` (the termwise
    limit `→ 1/j`) this is the second Tannery/dominated-convergence input for
    `W-P2`: the coefficient times `1/j` is dominated by the summable `1/j²`.
    Proof: `(1−p)pʲ/(1−pʲ) = pʲ/Σ_{i<j}pⁱ`, and each of the `j` summands
    `pⁱ (i<j)` is `≥ pʲ`, so `Σ_{i<j}pⁱ ≥ j·pʲ`. -/
theorem euler_tail_coeff_le {j : ℕ} (hj : 1 ≤ j) {p : K} (hp0 : 0 < p)
    (hp1 : p < 1) : (1 - p) * p ^ j / (1 - p ^ j) ≤ 1 / (j : K) := by
  have hspos : 0 < ∑ i ∈ Finset.range j, p ^ i :=
    Finset.sum_pos (fun i _ => pow_pos hp0 i)
      (Finset.nonempty_range_iff.mpr (by omega))
  have hsum : (1 : K) - p ^ j = (1 - p) * ∑ i ∈ Finset.range j, p ^ i := by
    have h2 : (∑ i ∈ Finset.range j, p ^ i) * (p - 1) = p ^ j - 1 :=
      geom_sum_mul p j
    linear_combination h2
  have heq : (1 - p) * p ^ j / (1 - p ^ j) = p ^ j / ∑ i ∈ Finset.range j, p ^ i := by
    rw [hsum, mul_div_mul_left _ _ (sub_pos.mpr hp1).ne']
  have hjpos : (0 : K) < (j : K) := by exact_mod_cast (by omega : (0 : ℕ) < j)
  -- `Σ_{i<j} pⁱ ≥ j·pʲ` since each of the `j` summands is `≥ pʲ`.
  have hbound : (j : K) * p ^ j ≤ ∑ i ∈ Finset.range j, p ^ i := by
    have hterm : ∀ i ∈ Finset.range j, p ^ j ≤ p ^ i := by
      intro i hi
      exact pow_le_pow_of_le_one hp0.le hp1.le (Finset.mem_range.mp hi).le
    have hle := Finset.card_nsmul_le_sum (Finset.range j) (fun i => p ^ i) (p ^ j) hterm
    rwa [Finset.card_range, nsmul_eq_mul] at hle
  rw [heq, div_le_iff₀ hspos]
  calc p ^ j = 1 / (j : K) * ((j : K) * p ^ j) := by field_simp
    _ ≤ 1 / (j : K) * ∑ i ∈ Finset.range j, p ^ i :=
        mul_le_mul_of_nonneg_left hbound (by positivity)

/-- Positivity of the `j`-th Lambert coefficient for `0 < p < 1`, `j ≥ 1`. -/
theorem euler_tail_coeff_nonneg {j : ℕ} (hj : 1 ≤ j) {p : K} (hp0 : 0 < p)
    (hp1 : p < 1) : 0 ≤ (1 - p) * p ^ j / (1 - p ^ j) := by
  have hpj1 : p ^ j < 1 := pow_lt_one₀ hp0.le hp1 (by omega)
  apply div_nonneg (mul_nonneg (by linarith) (by positivity))
  linarith


end QPochhammer
