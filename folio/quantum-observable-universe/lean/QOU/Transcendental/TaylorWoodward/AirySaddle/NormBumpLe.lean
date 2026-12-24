/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySaddle.RayFnBump

set_option autoImplicit false

/-!
# The Airy integral at the saddle point: `norm_bump_le`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem norm_bump_le {k : ℕ} (hk : k ≤ 1) {l : ℝ} (hl : 1 ≤ l) (w : ℝ) : ‖bump k l w‖ ≤ (1 + |w|) * Real.exp (-(2 / 3) * w ^ 2) := by
  rw [bump_def]
  have l3 : 1 ≤ l ^ 3 := one_le_pow₀ hl
  have aw := abs_nonneg w
  split_ifs with h
  · rw [norm_mul, norm_pow, norm_exp]
    have n : ‖1 + rayDir * w / (l : ℂ) ^ 3‖ ≤ 1 + |w| := by
      refine (norm_add_le _ _).trans ?_
      rw [norm_one, norm_div, norm_mul, norm_dir, one_mul, norm_real, norm_pow, norm_real, Real.norm_of_nonneg (by linarith : 0 ≤ l), Real.norm_eq_abs]
      linarith [div_le_self aw l3]
    have e : (-((w : ℂ) ^ 2) - rayDir * w ^ 3 / (3 * l ^ 3)).re = -w ^ 2 - √2 / 2 * (w ^ 3 / (3 * l ^ 3)) := by
      rw [show -((w : ℂ) ^ 2) - rayDir * w ^ 3 / (3 * l ^ 3) = ((-w ^ 2 : ℝ) : ℂ) - ((w ^ 3 / (3 * l ^ 3) : ℝ) : ℂ) * rayDir by push_cast; ring,
        sub_re, ofReal_re, re_ofReal_mul, dir_re]; ring
    refine mul_le_mul ?_ (Real.exp_le_exp.2 ?_) (Real.exp_pos _).le (by linarith)
    · calc _ ≤ (1 + |w|) ^ k := pow_le_pow_left₀ (norm_nonneg _) n k
        _ ≤ (1 + |w|) ^ 1 := pow_le_pow_right₀ (by linarith) hk
        _ = _ := pow_one _
    · rw [e]
      have q : -(√2 * w ^ 2) ≤ w ^ 3 / l ^ 3 := by
        rw [le_div_iff₀ (by linarith)]; nlinarith [mul_le_mul_of_nonneg_left h.le (sq_nonneg w)]
      have s := Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
      have q2 := mul_le_mul_of_nonneg_left q (Real.sqrt_nonneg 2)
      have : w ^ 3 / (3 * l ^ 3) = w ^ 3 / l ^ 3 / 3 := by field_simp
      rw [this]; nlinarith
  · rw [norm_zero]; positivity

end

end QOU.TaylorWoodward.AiryIntegral
