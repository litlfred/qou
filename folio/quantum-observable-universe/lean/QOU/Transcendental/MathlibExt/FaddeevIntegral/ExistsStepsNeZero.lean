/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LeftStepsLe
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# Off the poles the factors of the least number of steps do not vanish

Archimedean step: T3 `exists_steps_ne_zero`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- Off the poles the factors of the least number of steps do not vanish. -/
theorem exists_steps_ne_zero (hb : 0 < b.re) (hw : ∀ m n : ℕ, w * b ≠ -(m + n * (b * b))) :
    ∃ m : ℕ, 0 < (w + m * b).re ∧ ∀ j < m, 1 - expMul b (w + j * b) ≠ 0 := by
  refine ⟨leftSteps b w, (leftSteps_le_iff hb _).1 le_rfl, fun j hj h1 => ?_⟩
  have h2 := not_lt.1 fun h => absurd ((leftSteps_le_iff hb j).2 h) (not_le.2 hj)
  obtain ⟨k, hk⟩ := exp_eq_one_iff.1 (sub_eq_zero.1 h1).symm
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hn := normSq_pos.2 hb0
  have hr : 0 < b⁻¹.re := by rw [inv_re]; positivity
  have h3 : (w + j * b) * b = k := by
    apply mul_right_cancel₀ two_pi_I_ne_zero; linear_combination hk
  have h4 : w + j * b = k * b⁻¹ := by rw [eq_mul_inv_iff_mul_eq₀ hb0]; exact h3
  have h5 : (w + j * b).re = k * b⁻¹.re := by rw [h4]; simp
  rw [h5] at h2
  have h6 : (k:ℝ) ≤ 0 := by by_contra hc; push_neg at hc; nlinarith
  have h7 : k ≤ 0 := by exact_mod_cast h6
  obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (neg_nonneg.2 h7)
  refine hw n j ?_
  have h8 : (k:ℂ) = -(n:ℂ) := by
    have : k = -(n:ℤ) := by omega
    rw [this]; push_cast; ring
  rw [h8] at h3; linear_combination h3

end Complex.Faddeev
