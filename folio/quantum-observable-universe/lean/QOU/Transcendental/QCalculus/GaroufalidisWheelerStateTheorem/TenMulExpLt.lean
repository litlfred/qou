import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.Defs

/-!
# `GaroufalidisWheelerStateTheorem`, step 1 of 7: `ten_mul_exp_lt`

One archimedean step per module; the overview is in `GaroufalidisWheelerStateTheorem.lean`.

Archimedean step: T2 ten_mul_exp_lt
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

theorem ten_mul_exp_lt {t : ℝ} (ht : 2 / 5 < t) : 10 * Real.exp (-(2 * Real.pi * t)) < 1 := by
  have h1 : (27 / 10 : ℝ) < Real.exp 1 := by
    have := Real.exp_one_gt_d9; norm_num at this ⊢; linarith
  have h2 : (10 : ℝ) < Real.exp (5 / 2) := by
    have e2 : Real.exp (5 / 2) * Real.exp (5 / 2) = Real.exp 1 ^ 5 := by
      rw [← Real.exp_add, ← Real.exp_nat_mul]; norm_num
    have := pow_lt_pow_left₀ h1 (by norm_num) (by norm_num : (5 : ℕ) ≠ 0)
    have h3 := Real.exp_pos (5 / 2)
    by_contra hc
    push_neg at hc
    nlinarith
  have h3 : Real.exp (5 / 2) ≤ Real.exp (2 * Real.pi * t) := by
    refine Real.exp_le_exp.2 ?_
    nlinarith [Real.pi_gt_d2]
  rw [Real.exp_neg, ← div_eq_mul_inv, div_lt_one (Real.exp_pos _)]
  linarith

end QOU.QCalculus.GaroufalidisWheelerFigureEight
