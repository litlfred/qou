import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The step count of a Reeb circuit

Let `q` and `q - 1` be units of a commutative ring, `ħ = (q - 1) q⁻¹`, and `n ħ = 1`.
`reeb_operations_every_item` shows that `ħ` is a unit, that `n (q - 1) = q` and
`n = q (q - 1)⁻¹ = ħ⁻¹`, and, in a strictly ordered commutative ring with `q > 1`, that `0 < ħ < 1 < n`.
-/

set_option autoImplicit false

namespace QOU.QCalculus.ReebStepCount

/-- The order part. -/
theorem step_order {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (q : Kˣ)
    (hq : 1 < (q : K)) (n : K) (hn : n * (((q : K) - 1) * ((q⁻¹ : Kˣ) : K)) = 1) :
    0 < ((q : K) - 1) * ((q⁻¹ : Kˣ) : K) ∧ ((q : K) - 1) * ((q⁻¹ : Kˣ) : K) < 1 ∧ 1 < n := by
  have e : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := q.mul_inv
  have hq0 : 0 < (q : K) := zero_lt_one.trans hq
  have hp : 0 < ((q⁻¹ : Kˣ) : K) := by
    by_contra h
    have := mul_nonpos_of_nonneg_of_nonpos hq0.le (not_lt.1 h)
    rw [e] at this
    exact absurd this (not_le.2 zero_lt_one)
  have h1 : 0 < ((q : K) - 1) * ((q⁻¹ : Kˣ) : K) := mul_pos (sub_pos.2 hq) hp
  have h2 : ((q : K) - 1) * ((q⁻¹ : Kˣ) : K) < 1 := by
    rw [sub_mul, e, one_mul]; exact sub_lt_self 1 hp
  refine ⟨h1, h2, ?_⟩
  by_contra h
  have h3 := mul_le_mul_of_nonneg_right (not_lt.1 h) h1.le
  rw [hn, one_mul] at h3
  exact absurd h3 (not_le.2 h2)

/-- **`prop:reeb-operations-per-planck`**, every item. -/
theorem reeb_operations_every_item :
    (∀ {R : Type*} [CommRing R] (q : Rˣ), IsUnit ((q : R) - 1) → ∀ n : R,
      n * (((q : R) - 1) * ((q⁻¹ : Rˣ) : R)) = 1 →
      IsUnit (((q : R) - 1) * ((q⁻¹ : Rˣ) : R)) ∧ n * ((q : R) - 1) = q ∧
        n = q * Ring.inverse ((q : R) - 1) ∧ n = Ring.inverse (((q : R) - 1) * ((q⁻¹ : Rˣ) : R))) ∧
    (∀ {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (q : Kˣ), 1 < (q : K) →
      ∀ n : K, n * (((q : K) - 1) * ((q⁻¹ : Kˣ) : K)) = 1 →
      0 < ((q : K) - 1) * ((q⁻¹ : Kˣ) : K) ∧ ((q : K) - 1) * ((q⁻¹ : Kˣ) : K) < 1 ∧ 1 < n) ∧
    ∀ q : ℝ, 1 < q → 0 < (q - 1) * q⁻¹ ∧ (q - 1) * q⁻¹ < 1 ∧ 1 < q * (q - 1)⁻¹ ∧
      q * (q - 1)⁻¹ * ((q - 1) * q⁻¹) = 1 := by
  refine ⟨?_, fun q hq n hn => step_order q hq n hn, ?_⟩
  · intro R _ q hq1 n hn
    have e : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    have hu : IsUnit (((q : R) - 1) * ((q⁻¹ : Rˣ) : R)) := hq1.mul (q⁻¹).isUnit
    have h1 : n * ((q : R) - 1) = q := by linear_combination (q : R) * hn - n * ((q : R) - 1) * e
    refine ⟨hu, h1, ?_, ?_⟩
    · calc n = n * (((q : R) - 1) * Ring.inverse ((q : R) - 1)) := by
            rw [Ring.mul_inverse_cancel _ hq1, mul_one]
        _ = _ := by rw [← mul_assoc, h1]
    · calc n = n * ((((q : R) - 1) * ((q⁻¹ : Rˣ) : R)) * Ring.inverse (((q : R) - 1) * ((q⁻¹ : Rˣ) : R))) := by
            rw [Ring.mul_inverse_cancel _ hu, mul_one]
        _ = _ := by rw [← mul_assoc, hn, one_mul]
  · intro q hq
    have h0 : q ≠ 0 := (zero_lt_one.trans hq).ne'
    have h1 : q - 1 ≠ 0 := (sub_pos.2 hq).ne'
    have hn : q * (q - 1)⁻¹ * ((q - 1) * q⁻¹) = 1 := by
      calc q * (q - 1)⁻¹ * ((q - 1) * q⁻¹) = q * ((q - 1)⁻¹ * (q - 1)) * q⁻¹ := by ring
        _ = 1 := by rw [inv_mul_cancel₀ h1, mul_one, mul_inv_cancel₀ h0]
    have h := step_order (Units.mk0 q h0) hq (q * (q - 1)⁻¹) (by simpa using hn)
    exact ⟨by simpa using h.1, by simpa using h.2.1, h.2.2, hn⟩

end QOU.QCalculus.ReebStepCount
