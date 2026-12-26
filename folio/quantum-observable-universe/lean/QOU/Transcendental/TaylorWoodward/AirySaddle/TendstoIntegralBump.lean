/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySaddle.TendstoBump

set_option autoImplicit false

/-!
# The Airy integral at the saddle point: `tendsto_integral_bump`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem tendsto_integral_bump {k : ℕ} (hk : k ≤ 1) : Tendsto (fun l => ∫ w : ℝ, bump k l w) atTop (𝓝 (√Real.pi : ℝ)) := by
  have g : ∫ w : ℝ, ((Real.exp (-1 * w ^ 2) : ℝ) : ℂ) = (√Real.pi : ℝ) := by
    rw [integral_complex_ofReal, integral_gaussian, div_one]
  rw [← g]
  refine tendsto_integral_filter_of_dominated_convergence (fun w => (1 + |w|) * Real.exp (-(2 / 3) * w ^ 2)) ?_ ?_ ?_ (Eventually.of_forall (tendsto_bump k))
  · refine Eventually.of_forall fun l => Measurable.aestronglyMeasurable ?_
    have : bump k l = fun w => _ := funext fun w => bump_def k l w
    rw [this]
    exact Measurable.ite measurableSet_Ioi (by fun_prop) measurable_const
  · exact (eventually_ge_atTop 1).mono fun l hl => Eventually.of_forall (norm_bump_le hk hl)
  · have a := integrable_exp_neg_mul_sq (show (0 : ℝ) < 2 / 3 by norm_num)
    have b := (integrable_mul_exp_neg_mul_sq (show (0 : ℝ) < 2 / 3 by norm_num)).norm
    refine (a.add b).congr (Eventually.of_forall fun w => ?_)
    simp only [Pi.add_apply, norm_mul, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]; ring

end

end QOU.TaylorWoodward.AiryIntegral
