/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryAsymptotics.NormDirExp

set_option autoImplicit false

/-!
# Asymptotics of the Airy solution: `tendsto_sol`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- **The oscillating asymptotics.** -/
theorem tendsto_sol : Tendsto (fun l : ℝ => l * sol (-l ^ 4) - √Real.pi * (rayDir * exp (-(I * (2 / 3 * l ^ 6 : ℝ))))) atTop (𝓝 0) := by
  have a := (tendsto_integral_bump zero_le_one).sub_const ((√Real.pi : ℝ) : ℂ)
  rw [sub_self] at a
  have b : Tendsto (fun l : ℝ => rayDir * exp (-(I * (2 / 3 * l ^ 6 : ℝ))) * ((∫ w : ℝ, bump 0 l w) - (√Real.pi : ℝ))) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero] at a ⊢
    refine a.congr fun l => ?_
    rw [norm_mul _ (_ - _), norm_dir_exp, one_mul]
  have c := b.add ((norm_tail_mul_le zero_le_one).const_mul I)
  rw [mul_zero, add_zero] at c
  refine c.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with l hl
  have l0 : (l : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
  rw [sol_eq (-l ^ 4) (l ^ 2), rayInt_bump 0 hl]
  field_simp
  ring

end

end QOU.TaylorWoodward.AiryIntegral
