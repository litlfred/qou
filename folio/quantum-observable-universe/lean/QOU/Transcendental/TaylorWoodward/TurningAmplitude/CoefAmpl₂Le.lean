/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAmplitude.CoefAnglDeriv₂

set_option autoImplicit false

/-!
# Amplitude and angle of a three term recurrence: `Coef.ampl₂_le`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

variable {J : Set ℝ} {C : ℝ} {a a₁ a₂ a₃ : ℝ → ℝ}

variable {x : ℝ}

theorem Coef.ampl₂_le (H : Coef J C a a₁ a₂ a₃) (hC : 1 ≤ C) (hx : x ∈ J) (h : 0 < gap a x) :
    |(a₁ x ^ 2 + a x * a₂ x) / 2 * gap a x ^ (-(5 / 4) : ℝ) + 5 / 4 * (a x * a₁ x) ^ 2 * gap a x ^ (-(9 / 4) : ℝ)| ≤
      3 * C ^ 2 * gap a x ^ (-(9 / 4) : ℝ) := by
  have m := Real.rpow_le_rpow_of_exponent_ge h (sub_le_self 1 (sq_nonneg (a x))) (show (-(9 / 4) : ℝ) ≤ -(5 / 4) by norm_num)
  have p1 := Real.rpow_pos_of_pos h (-(5 / 4))
  have p2 := Real.rpow_pos_of_pos h (-(9 / 4))
  have b0 := H.b0 x hx
  have b1 := H.b1 x hx
  have b2 := H.b2 x hx
  have c1 : a₁ x ^ 2 ≤ C ^ 2 := by rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) b1 2
  have c2 : |a x * a₂ x| ≤ C ^ 2 := by
    rw [abs_mul]; calc _ ≤ 1 * C := mul_le_mul b0 b2 (abs_nonneg _) zero_le_one
      _ ≤ _ := by nlinarith
  have c3 : (a x * a₁ x) ^ 2 ≤ C ^ 2 := by
    rw [← sq_abs, abs_mul]; refine pow_le_pow_left₀ (by positivity) ?_ 2
    calc _ ≤ 1 * C := mul_le_mul b0 b1 (abs_nonneg _) zero_le_one
      _ = _ := one_mul _
  refine (abs_add_le _ _).trans ?_
  have q1 : |(a₁ x ^ 2 + a x * a₂ x) / 2| ≤ C ^ 2 := by
    rw [abs_le] at c2 ⊢; constructor <;> nlinarith [sq_nonneg (a₁ x)]
  rw [abs_mul, abs_of_pos p1, abs_of_nonneg (by positivity : 0 ≤ 5 / 4 * (a x * a₁ x) ^ 2 * gap a x ^ (-(9 / 4) : ℝ))]
  have r1 := mul_le_mul q1 m p1.le (by positivity)
  have r2 := mul_le_mul_of_nonneg_right c3 p2.le
  nlinarith [mul_nonneg (sq_nonneg C) p2.le]

end

end QOU.TaylorWoodward.TurningPoint
