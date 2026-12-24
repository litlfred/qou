/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import QOU.Transcendental.TaylorWoodward.AirySaddle

set_option autoImplicit false

/-!
# Asymptotics of the Airy solution

`l sol (-l^4)` is asymptotic to `√π exp (i (π / 4 - 2 / 3 l^6))`, and the derivative accordingly.
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem rayInt_bump (k : ℕ) {l : ℝ} (hl : 0 < l) : rayInt rayDir k (-(I * (l ^ 2 : ℝ))) (-l ^ 4) =
    (l : ℂ)⁻¹ * (l ^ (2 * k) * exp (-(I * (2 / 3 * l ^ 6 : ℝ))) * ∫ w : ℝ, bump k l w) := by
  set g : ℝ → ℂ := (Ioi (0 : ℝ)).indicator (rayFn rayDir k (-(I * (l ^ 2 : ℝ))) (-l ^ 4)) with hg
  have h1 : rayInt rayDir k (-(I * (l ^ 2 : ℝ))) (-l ^ 4) = ∫ v, g v := by rw [rayInt, hg, integral_indicator measurableSet_Ioi]
  have h2 : ∫ w : ℝ, g (w / l + √2 * l ^ 2) = l * ∫ v, g v := by
    rw [Measure.integral_comp_div (fun v => g (v + √2 * l ^ 2)) l, integral_add_right_eq_self, abs_of_pos hl, real_smul]
  have h3 : ∫ w : ℝ, g (w / l + √2 * l ^ 2) = l ^ (2 * k) * exp (-(I * (2 / 3 * l ^ 6 : ℝ))) * ∫ w : ℝ, bump k l w := by
    rw [← integral_const_mul]
    refine integral_congr_ae (Eventually.of_forall fun w => ?_)
    have i : 0 < w / l + √2 * l ^ 2 ↔ -(√2 * l ^ 3) < w := by
      rw [← mul_pos_iff_of_pos_right hl, add_mul, div_mul_cancel₀ _ hl.ne', show √2 * l ^ 2 * l = √2 * l ^ 3 by ring]
      constructor <;> intro h <;> linarith
    show g (w / l + √2 * l ^ 2) = _
    by_cases h : -(√2 * l ^ 3) < w
    · rw [hg, indicator_of_mem (mem_Ioi.2 (i.2 h)), rayFn_bump k hl h]
    · rw [hg, indicator_of_notMem (show w / l + √2 * l ^ 2 ∉ Ioi (0 : ℝ) from fun q => h (i.1 q))]; beta_reduce; rw [bump_def, if_neg h, mul_zero]
  have l0 : (l : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
  rw [h1, ← h3, h2, inv_mul_cancel_left₀ l0]

end

end QOU.TaylorWoodward.AiryIntegral
