import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.PhysicalLayerConversionDiverges
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter

/-!
# `q_ns_enstrophy_order_parameter`, step 14 of 14: `partA_trivial_over_weakened_class`

Split from `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 partA_trivial_over_weakened_class
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger

/-- **Part A is trivially satisfiable over the weakened class.**  The
    family `junkContext` has the `q`-independent initial datum `δ_{k,1}`,
    yet for every bound `M` there are, for all `q` close to `1`, times at
    which its enstrophy exceeds `M`.  Hence any Part A stated only over
    `QNsWellposednessContext` would be vacuous. -/
theorem partA_trivial_over_weakened_class (M : ℝ) :
    ∀ᶠ q in 𝓝[>] (1 : ℝ), ∃ hq : 1 < q,
      (∀ k, (junkContext q hq).v_hat k (junkContext q hq).v₀
          = if k = 1 then 1 else 0) ∧
      ∃ t : ℝ, 0 ≤ t ∧ M ≤ @qnsEnstrophy (junkContext q hq) (t : ℝ) := by
  have hc : Tendsto (fun q : ℝ => 1 / (q - 1)) (𝓝[>] 1) atTop := by
    have h1 : Tendsto (fun q : ℝ => q - 1) (𝓝[>] 1) (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
      · have := (Filter.tendsto_id (x := 𝓝 (1 : ℝ))).sub_const 1
        simpa using this.mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with q hq
        exact sub_pos.mpr (show (1 : ℝ) < q from hq)
    have h2 : Tendsto (fun q : ℝ => (q - 1)⁻¹) (𝓝[>] 1) atTop := h1.inv_tendsto_nhdsGT_zero
    simpa only [one_div] using h2
  filter_upwards [self_mem_nhdsWithin, hc.eventually (eventually_ge_atTop (2 * |M|))]
    with q hq hcq
  have hq' : (1 : ℝ) < q := hq
  refine ⟨hq', fun k => ?_, Real.log 2, Real.log_nonneg (by norm_num), ?_⟩
  · show (if k = 1 then junkAmp (1 / (q - 1)) 0 else 0) = if k = 1 then 1 else 0
    simp [junkAmp]
  · have hE : @qnsEnstrophy (junkContext q hq') (Real.log 2 : ℝ)
        = junkAmp (1 / (q - 1)) (Real.log 2) ^ 2 := by
      have := omega_single (junkAmp (1 / (q - 1)) (Real.log 2)) q hq'
      unfold omega at this
      exact this
    rw [hE]
    have hexp : Real.exp (-Real.log 2) = 1 / 2 := by
      rw [Real.exp_neg, Real.exp_log (by norm_num)]; norm_num
    have hval : junkAmp (1 / (q - 1)) (Real.log 2) = 1 + 1 / (q - 1) / 2 := by
      unfold junkAmp; rw [hexp]; ring
    rw [hval]
    have hpos : 0 ≤ 1 / (q - 1) := le_of_lt (one_div_pos.mpr (sub_pos.mpr hq'))
    have hM : M ≤ |M| := le_abs_self M
    nlinarith [sq_nonneg (1 / (q - 1) / 2)]

end QOU.FluidDynamics.EnstrophyOrderParameter
