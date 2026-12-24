import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
/-!
# Square bounds on the q-integer `[k]` for `q > 1`

Over an ordered commutative ring `R` with `q·q' = 1` and `1 < q`, the q-integer is the
Laurent sum `[k] = Σ_{j<k} q^{k-1-j} q'^j` (no division). Proved here:

* `0 ≤ [k]` and `[k] ≤ [k+1]`;
* `q^{k-1} ≤ [k]` for `k ≥ 1`, hence `q^{2k-2} ≤ [k]^2`;
* `(q - q')² [k]² ≤ q^{2k} + q'^{2k}`, the denominator-cleared form of
  `[k]^2 ≤ q^{2k}(1 + q^{-4k})/(q - q^{-1})^2`.

These are the two-sided eigenvalue bounds of part (b) of the q-spectral Sobolev
statement (bean qou-9li9). Ring-first: `q'` is a second variable with `q·q' = 1`,
and no fraction or real number enters. The recursive `QOU.PreTranscription.qn` agrees
with this sum (both satisfy `(q - q')[k] = q^k - q'^k`); this file does not import it.
-/
namespace QOU.FluidDynamics.QIntSquareBounds

open Finset

section Ring
variable {R : Type*} [CommRing R] (q q' : R)

/-- The q-integer as a Laurent sum: `[k] = Σ_{j<k} q^{k-1-j} q'^j`. -/
def qInt (k : ℕ) : R := ∑ j ∈ range k, q ^ (k - 1 - j) * q' ^ j

@[simp] theorem qInt_zero : qInt q q' 0 = 0 := by simp [qInt]

/-- Recurrence `[k+1] = q[k] + q'^k`. -/
theorem qInt_succ (k : ℕ) : qInt q q' (k + 1) = q * qInt q q' k + q' ^ k := by
  unfold qInt
  rw [sum_range_succ, mul_sum]
  congr 1
  · refine sum_congr rfl fun j hj => ?_
    have hj' := mem_range.mp hj
    have : k + 1 - 1 - j = (k - 1 - j) + 1 := by omega
    rw [this, pow_succ]; ring
  · simp

/-- `(q - q')[k] = q^k - q'^k` (the telescoping identity; it needs no `q q' = 1`). -/
theorem qInt_mul_sub (k : ℕ) :
    (q - q') * qInt q q' k = q ^ k - q' ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [qInt_succ, pow_succ, pow_succ]
    linear_combination q * ih

end Ring

section Ordered
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
  (q q' : R) (hq : q * q' = 1) (h1 : 1 < q)
include hq h1

theorem q'_pos : 0 < q' := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  by_contra h
  push_neg at h
  have : q * q' ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
  linarith

/-- `0 ≤ [k]`. -/
theorem qInt_nonneg (k : ℕ) : 0 ≤ qInt q q' k := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hq'0 := q'_pos q q' hq h1
  unfold qInt
  exact sum_nonneg fun j _ => by positivity

/-- `[k] ≤ [k+1]`. -/
theorem qInt_le_succ (k : ℕ) : qInt q q' k ≤ qInt q q' (k + 1) := by
  have h0 := qInt_nonneg q q' hq h1 k
  have hq'0 := q'_pos q q' hq h1
  rw [qInt_succ]
  have : qInt q q' k ≤ q * qInt q q' k := by nlinarith
  have : (0 : R) ≤ q' ^ k := by positivity
  linarith

/-- `q^k ≤ [k+1]`. -/
theorem pow_le_qInt_succ (k : ℕ) : q ^ k ≤ qInt q q' (k + 1) := by
  have hq'0 := q'_pos q q' hq h1
  have h0 := qInt_nonneg q q' hq h1 k
  induction k with
  | zero => simp [qInt]
  | succ k ih =>
    rw [qInt_succ, pow_succ]
    have hk := ih (qInt_nonneg q q' hq h1 k)
    have : (0 : R) ≤ q' ^ (k + 1) := by positivity
    have hq0 : (0 : R) ≤ q := by linarith
    nlinarith [mul_le_mul_of_nonneg_left hk hq0]

/-- `q^{k-1} ≤ [k]` for `k ≥ 1`. -/
theorem pow_pred_le_qInt (k : ℕ) (hk : 1 ≤ k) : q ^ (k - 1) ≤ qInt q q' k := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  simpa using pow_le_qInt_succ q q' hq h1 m

/-- Lower square bound `q^{2k-2} ≤ [k]^2` for `k ≥ 1`. -/
theorem pow_le_qInt_sq (k : ℕ) (hk : 1 ≤ k) : q ^ (2 * k - 2) ≤ qInt q q' k ^ 2 := by
  have hl := pow_pred_le_qInt q q' hq h1 k hk
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hp : (0 : R) ≤ q ^ (k - 1) := by positivity
  have : 2 * k - 2 = (k - 1) * 2 := by omega
  rw [this, pow_mul]
  exact pow_le_pow_left₀ hp hl 2

omit h1 in
/-- Upper square bound, denominators cleared: `(q - q')² [k]² ≤ q^{2k} + q'^{2k}`. -/
theorem sub_sq_mul_qInt_sq_le (k : ℕ) :
    (q - q') ^ 2 * qInt q q' k ^ 2 ≤ q ^ (2 * k) + q' ^ (2 * k) := by
  have h := qInt_mul_sub q q' k
  have hpk : (q * q') ^ k = 1 := by rw [hq, one_pow]
  have e : (q - q') ^ 2 * qInt q q' k ^ 2
      = q ^ (2 * k) + q' ^ (2 * k) - 2 * (q * q') ^ k := by
    rw [show (q - q') ^ 2 * qInt q q' k ^ 2 = ((q - q') * qInt q q' k) ^ 2 by ring, h,
      mul_pow, pow_mul, pow_mul]
    ring
  rw [e, hpk]
  linarith

/-- The statement of the proposition: positivity, monotonicity and both square bounds. -/
theorem qInt_square_bounds :
    (∀ k, 0 ≤ qInt q q' k ∧ qInt q q' k ≤ qInt q q' (k + 1) ∧
      (q - q') ^ 2 * qInt q q' k ^ 2 ≤ q ^ (2 * k) + q' ^ (2 * k)) ∧
    ∀ k, 1 ≤ k → q ^ (2 * k - 2) ≤ qInt q q' k ^ 2 :=
  ⟨fun k => ⟨qInt_nonneg q q' hq h1 k, qInt_le_succ q q' hq h1 k,
    sub_sq_mul_qInt_sq_le q q' hq k⟩, pow_le_qInt_sq q q' hq h1⟩

end Ordered

end QOU.FluidDynamics.QIntSquareBounds
