import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith

/-!
# Vertical rays and the inversion of the upper half-plane

The coordinates of `z + t i`, and the fact that `z ↦ -1/z` preserves `Im z > 0`.
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex

theorem im_add (z : ℂ) (t : ℝ) : (z + t * I).im = z.im + t := by simp

theorem re_add (z : ℂ) (t : ℝ) : (z + t * I).re = z.re := by simp

/-- The inversion `z ↦ -1/z` maps the upper half-plane to itself. -/
theorem neg_inv_im {z : ℂ} (hz : 0 < z.im) : 0 < (-1 / z).im := by
  have h0 : z ≠ 0 := fun h => by simp [h] at hz
  rw [neg_div, one_div, neg_im, inv_im, neg_div, neg_neg]
  exact div_pos hz (normSq_pos.mpr h0)

/-- Over `[-1/2, 1/2]` the unit circle stays above height `1/2`. -/
theorem one_sub_sq_ge {x : ℝ} (hx : x ∈ Set.Icc (-(1 / 2) : ℝ) (1 / 2)) : 1 / 4 ≤ 1 - x ^ 2 := by
  nlinarith [hx.1, hx.2]

end UpperPrimitive
