import QOU.Nuclear.E0WeightCandidates
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
-/

set_option autoImplicit false

/-!
# Archimedean Limits & `Real.sqrt` Sign-Change Witness for `QOU.Nuclear.E0WeightCandidates`

Behind-the-boundary (`QOU/Transcendental/`) companion to `QOU.Nuclear.E0WeightCandidates`
(bean `qou-dk7p`): proves the `q → 1⁺` real limits `cell_unit_limit` and `cell_weight_limit`
and proves the `q → 1⁺` real limits. The sign change of `T` between `q² = 2.47` and
`q² = 2.48` is `t_sign_change_of_sq` (generic, any `q` with that square); at the real square
roots it is `t_sign_change_of_sq (Real.sq_sqrt _) (Real.sq_sqrt _)`. The named copy
`t_sign_change` is in the fsh-guts bin (per-theorem strangler, shard S1-nuclear).
-/

namespace QOU.QBeta.E0WeightCandidates

open QOU.QBeta.WeightSpaceMarkov Filter Topology

/-- `log q / (q (q - 1)) → 1` as `q → 1⁺`: the MeV cell `2 E₀ log q` tends to `2 m_e`. -/
theorem cell_unit_limit :
    Tendsto (fun q : ℝ => Real.log q / (q * (q - 1))) (𝓝[>] 1) (𝓝 1) := by
  have hd : HasDerivAt Real.log 1 1 := by simpa using Real.hasDerivAt_log one_ne_zero
  have hs := hd.tendsto_slope_zero_right
  have h1 : Tendsto (fun t : ℝ => Real.log (1 + t) / t) (𝓝[>] 0) (𝓝 1) := by
    refine hs.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with t _ht
    simp [Real.log_one, div_eq_inv_mul]
  have h2 : Tendsto (fun q : ℝ => Real.log q / (q - 1)) (𝓝[>] 1) (𝓝 1) := by
    have hmap : Tendsto (fun q : ℝ => q - 1) (𝓝[>] 1) (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ ?_ ?_
      · have : Tendsto (fun q : ℝ => q - 1) (𝓝 1) (𝓝 (1 - 1)) :=
          (continuous_id.sub continuous_const).tendsto 1
        simpa using this.mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with q hq
        simpa using sub_pos.mpr (show (1 : ℝ) < q from hq)
    refine (h1.comp hmap).congr' ?_
    filter_upwards with q
    simp
  have h3 : Tendsto (fun q : ℝ => q⁻¹) (𝓝[>] 1) (𝓝 1) := by
    have : Tendsto (fun q : ℝ => q⁻¹) (𝓝 1) (𝓝 (1 : ℝ)⁻¹) :=
      (continuousAt_inv₀ one_ne_zero).tendsto
    simpa using this.mono_left nhdsWithin_le_nhds
  have := h3.mul h2
  simp only [one_mul] at this
  refine this.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with q hq
  have hq0 : q ≠ 0 := by linarith [show (1 : ℝ) < q from hq]
  field_simp

/-- The n–p cell weight `2 (q - 1) log q / q³ → 0` as `q → 1⁺`. -/
theorem cell_weight_limit :
    Tendsto (fun q : ℝ => 2 * (q - 1) * Real.log q / q ^ 3) (𝓝[>] 1) (𝓝 0) := by
  have hc : Continuous (fun q : ℝ => 2 * (q - 1)) := by continuity
  have : Tendsto (fun q : ℝ => 2 * (q - 1) * Real.log q / q ^ 3) (𝓝 1)
      (𝓝 (2 * (1 - 1) * Real.log 1 / 1 ^ 3)) := by
    refine ((hc.tendsto 1).mul ?_).div ((continuous_pow 3).tendsto 1) (by norm_num)
    exact (Real.continuousAt_log one_ne_zero).tendsto
  simpa using this.mono_left nhdsWithin_le_nhds

end QOU.QBeta.E0WeightCandidates
