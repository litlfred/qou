import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Fractional linear identities on the upper half-plane

The points `-1 / τ`, `5 τ` and `τ / (5 τ + 1)`, which occur in the action of `Γ₀(5)` on forms that
are given on the generators.
-/

set_option autoImplicit false
open Complex

namespace MathlibExt.BringSchottkyZeros

/-- The inversion preserves the upper half-plane. -/
theorem im_neg_inv {τ : ℂ} (h : 0 < τ.im) : 0 < (-1 / τ).im := by
  rw [neg_div, neg_im, one_div, inv_im, neg_div, neg_neg]
  exact div_pos h (normSq_pos.2 fun e => by simp [e] at h)

/-- A linear function with real coefficients has no zero in the half-plane. -/
theorem lin_ne {τ : ℂ} (h : 0 < τ.im) {a : ℝ} (ha : a ≠ 0) (b : ℝ) : (a : ℂ) * τ + b ≠ 0 :=
  fun e => by
    have := congrArg Complex.im e
    simp [ha, h.ne'] at this

/-- The element `τ ↦ τ / (5 τ + 1)` as a product of inversions and a translation. -/
theorem low_eq {τ : ℂ} (h : 0 < τ.im) : -1 / (-1 / τ - 5) = τ / (5 * τ + 1) ∧
    -1 / (-1 / (5 * τ) - 1) = 5 * (τ / (5 * τ + 1)) ∧ -1 / τ - 5 ≠ 0 ∧ -1 / (5 * τ) - 1 ≠ 0 ∧
    (-1 / τ - 5) * τ = -(5 * τ + 1) ∧ (-1 / (5 * τ) - 1) * (5 * τ) = -(5 * τ + 1) := by
  have h0 : τ ≠ 0 := fun e => by simp [e] at h
  have h5 : 5 * τ + 1 ≠ 0 := by simpa using lin_ne h (by norm_num : (5 : ℝ) ≠ 0) 1
  have e1 : -1 / τ - 5 = -(5 * τ + 1) / τ := by field_simp; ring
  have e2 : -1 / (5 * τ) - 1 = -(5 * τ + 1) / (5 * τ) := by field_simp; ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [e1]; field_simp
  · rw [e2]; field_simp
  · rw [e1]; exact div_ne_zero (neg_ne_zero.2 h5) h0
  · rw [e2]; exact div_ne_zero (neg_ne_zero.2 h5) (by simpa using h0)
  · rw [e1]; field_simp
  · rw [e2]; field_simp

/-- The half-plane is stable under `τ ↦ 5 τ`. -/
theorem im_five {τ : ℂ} (h : 0 < τ.im) : 0 < (5 * τ).im := by simpa using h

end MathlibExt.BringSchottkyZeros
