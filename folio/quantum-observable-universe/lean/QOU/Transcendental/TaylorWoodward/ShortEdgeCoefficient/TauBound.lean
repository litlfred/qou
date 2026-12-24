/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ShortEdgeCoefficient.TauNonneg

set_option autoImplicit false

/-!
# The outer coefficients of the recurrence near a short edge: `tau_bound`
-/

namespace QOU.TaylorWoodward

noncomputable section

/-- **The outer coefficient is `1 + O(h² + h²/x²)`.** -/
theorem tau_bound {x h : ℝ} (hx : 0 < x) (hh : 0 < x + 2 * h) (h1 : |h| ≤ 1) :
    |edgeRatio x h - 1| ≤ 100 * (h ^ 2 + h ^ 2 / (x * (x + 2 * h))) := by
  have p1 : 0 < Real.sinh (x / 2) := Real.sinh_pos_iff.2 (by linarith)
  have p2 : 0 < Real.sinh (x / 2 + h) := Real.sinh_pos_iff.2 (by linarith)
  have p3 := Real.one_le_cosh (x / 2)
  have t0 := tau_nonneg hx hh
  have s1 := sinh_half_sq_le h1
  have s2 : h ^ 2 ≤ 1 := by rw [← sq_abs]; exact pow_le_one₀ (abs_nonneg h) h1
  have s3 : Real.sinh (h / 2) ^ 2 ≤ 1 := s1.trans s2
  have s4 := cosh_sub_sq_le (x / 2) s3
  have pr : 0 < x * (x + 2 * h) := mul_pos hx hh
  have A1 : Real.sinh (h / 2) ^ 2 / (Real.sinh (x / 2) * Real.sinh (x / 2 + h)) ≤ 4 * (h ^ 2 / (x * (x + 2 * h))) := by
    have q1 : x / 2 ≤ Real.sinh (x / 2) := Real.self_le_sinh_iff.2 (by linarith)
    have q2 : x / 2 + h ≤ Real.sinh (x / 2 + h) := Real.self_le_sinh_iff.2 (by linarith)
    refine (div_le_div₀ (sq_nonneg h) s1 (mul_pos (by linarith) (by linarith))
      (mul_le_mul q1 q2 (by linarith) p1.le)).trans (le_of_eq ?_)
    rw [show x / 2 * (x / 2 + h) = x * (x + 2 * h) / 4 by ring, div_div_eq_mul_div]; ring
  have B1 : Real.sinh (h / 2) ^ 2 * (2 * Real.cosh (x / 2) ^ 2 + Real.sinh (h / 2) ^ 2 +
      Real.cosh (x / 2 - h / 2) ^ 2) / Real.cosh (x / 2) ^ 4 ≤ 11 * h ^ 2 := by
    rw [div_le_iff₀ (by positivity)]
    have r := one_le_pow₀ (n := 2) p3
    have q : 2 * Real.cosh (x / 2) ^ 2 + Real.sinh (h / 2) ^ 2 + Real.cosh (x / 2 - h / 2) ^ 2 ≤
        11 * Real.cosh (x / 2) ^ 4 := by
      rw [show Real.cosh (x / 2) ^ 4 = Real.cosh (x / 2) ^ 2 * Real.cosh (x / 2) ^ 2 by ring]
      generalize Real.cosh (x / 2) ^ 2 = X at *
      nlinarith
    have := mul_le_mul s1 q (by positivity) (sq_nonneg h)
    linarith
  have key : |edgeRatio x h - 1| ≤ |edgeRatio x h ^ 2 - 1| := by
    rw [show edgeRatio x h ^ 2 - 1 = (edgeRatio x h - 1) * (edgeRatio x h + 1) by ring, abs_mul]
    refine le_mul_of_one_le_right (abs_nonneg _) ?_
    rw [abs_of_nonneg (by linarith)]; linarith
  refine key.trans ?_
  rw [tau_sq hx hh]
  have A0 : 0 ≤ Real.sinh (h / 2) ^ 2 / (Real.sinh (x / 2) * Real.sinh (x / 2 + h)) := by positivity
  have B0 : 0 ≤ Real.sinh (h / 2) ^ 2 * (2 * Real.cosh (x / 2) ^ 2 + Real.sinh (h / 2) ^ 2 +
      Real.cosh (x / 2 - h / 2) ^ 2) / Real.cosh (x / 2) ^ 4 := by positivity
  generalize Real.sinh (h / 2) ^ 2 / (Real.sinh (x / 2) * Real.sinh (x / 2 + h)) = A at *
  generalize Real.sinh (h / 2) ^ 2 * (2 * Real.cosh (x / 2) ^ 2 + Real.sinh (h / 2) ^ 2 +
      Real.cosh (x / 2 - h / 2) ^ 2) / Real.cosh (x / 2) ^ 4 = B at *
  have q := div_nonneg (sq_nonneg h) pr.le
  generalize h ^ 2 / (x * (x + 2 * h)) = Q at *
  have m := mul_nonneg A0 B0
  have B2 : B ≤ 11 := by linarith
  have m2 := mul_le_mul_of_nonneg_left B2 A0
  rw [show (1 + A) * (1 + B) - 1 = A + B + A * B by ring, abs_of_nonneg (by linarith)]
  linarith

end

end QOU.TaylorWoodward
