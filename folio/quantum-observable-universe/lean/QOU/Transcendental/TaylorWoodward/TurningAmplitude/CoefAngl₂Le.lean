/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAmplitude.CoefAmpl₂Le

set_option autoImplicit false

/-!
# Amplitude and angle of a three term recurrence: `Coef.angl₂_le`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

variable {J : Set ℝ} {C : ℝ} {a a₁ a₂ a₃ : ℝ → ℝ}

variable {x : ℝ}

theorem Coef.angl₂_le (H : Coef J C a a₁ a₂ a₃) (hC : 1 ≤ C) (hx : x ∈ J) (h : 0 < gap a x) :
    |-(a₂ x * gap a x ^ (-(1 / 2) : ℝ) + a x * a₁ x ^ 2 * gap a x ^ (-(3 / 2) : ℝ))| ≤ 2 * C ^ 2 * gap a x ^ (-(3 / 2) : ℝ) := by
  have m := Real.rpow_le_rpow_of_exponent_ge h (sub_le_self 1 (sq_nonneg (a x))) (show (-(3 / 2) : ℝ) ≤ -(1 / 2) by norm_num)
  have p1 := Real.rpow_pos_of_pos h (-(1 / 2))
  have p2 := Real.rpow_pos_of_pos h (-(3 / 2))
  have b1 := H.b1 x hx
  have c1 : a₁ x ^ 2 ≤ C ^ 2 := by rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) b1 2
  have c2 : |a₂ x| ≤ C ^ 2 := (H.b2 x hx).trans (by nlinarith)
  rw [abs_neg]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_mul, abs_mul, abs_of_pos p1, abs_of_pos p2, abs_of_nonneg (sq_nonneg (a₁ x))]
  have r1 := mul_le_mul c2 m p1.le (by positivity)
  have r2 := mul_le_mul_of_nonneg_right (mul_le_mul (H.b0 x hx) c1 (sq_nonneg _) zero_le_one) p2.le
  linarith

end

end QOU.TaylorWoodward.TurningPoint
