/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryAsymptotics.NormTailLe

set_option autoImplicit false

/-!
# Asymptotics of the Airy solution: `norm_tail_mul_le`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem norm_tail_mul_le {k : ℕ} (hk : k ≤ 1) : Tendsto (fun l : ℝ => (l : ℂ) * rayInt (-I) k (-(I * (l ^ 2 : ℝ))) (-l ^ 4)) atTop (𝓝 0) := by
  rw [tendsto_zero_iff_norm_tendsto_zero]
  have t : Tendsto (fun l : ℝ => l ^ 1 * Real.exp (-l)) atTop (𝓝 0) := Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ t
  filter_upwards [eventually_ge_atTop 2] with l hl
  rw [norm_mul, norm_real, Real.norm_of_nonneg (by linarith), pow_one]
  exact mul_le_mul_of_nonneg_left (norm_tail_le hk hl) (by linarith)

end

end QOU.TaylorWoodward.AiryIntegral
