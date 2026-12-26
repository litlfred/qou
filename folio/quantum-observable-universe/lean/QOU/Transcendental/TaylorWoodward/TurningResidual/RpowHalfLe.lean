/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAmplitude

set_option autoImplicit false

/-!
# The residual of the oscillating solution

The oscillating function with this amplitude and angle solves the recurrence up to `e^2 (1 - a^2)^(-2)`.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

variable {J : Set ℝ} {C : ℝ} {a a₁ a₂ a₃ : ℝ → ℝ}

theorem rpow_half_le {D E p B : ℝ} (hD : 0 < D) (h : D / 2 ≤ E) (hp : p ≤ 0) (hB : (2 : ℝ) ^ (-p) ≤ B) : E ^ p ≤ B * D ^ p := by
  calc E ^ p ≤ (D / 2) ^ p := Real.rpow_le_rpow_of_nonpos (by linarith) h hp
    _ = 2 ^ (-p) * D ^ p := by rw [Real.div_rpow hD.le (by norm_num), Real.rpow_neg (by norm_num)]; ring
    _ ≤ _ := mul_le_mul_of_nonneg_right hB (Real.rpow_pos_of_pos hD p).le

end

end QOU.TaylorWoodward.TurningPoint
