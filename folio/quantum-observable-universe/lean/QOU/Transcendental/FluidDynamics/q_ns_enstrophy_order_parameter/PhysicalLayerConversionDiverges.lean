import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.OmegaDeltaOne
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter

/-!
# `q_ns_enstrophy_order_parameter`, step 13 of 14: `physical_layer_conversion_diverges`

Split from `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 physical_layer_conversion_diverges
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger

/-- **Unit-artifact divergence.**  For fixed `Ω_phys > 0`,
    `Ω_phys / (q − 1)² → +∞` as `q → 1⁺`. -/
theorem physical_layer_conversion_diverges {Ωp : ℝ} (hΩ : 0 < Ωp) :
    Tendsto (fun q : ℝ => Ωp / (q - 1) ^ 2) (𝓝[>] 1) atTop := by
  have h0 : Tendsto (fun q : ℝ => (q - 1) ^ 2) (𝓝[>] 1) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · have : Tendsto (fun q : ℝ => (q - 1) ^ 2) (𝓝 1) (𝓝 ((1 - 1) ^ 2)) :=
        ((continuous_id.sub continuous_const).pow 2).tendsto 1
      simpa using this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with q hq
      exact pow_pos (sub_pos.mpr (show (1 : ℝ) < q from hq)) 2
  refine (h0.inv_tendsto_nhdsGT_zero.const_mul_atTop hΩ).congr (fun q => ?_)
  simp [div_eq_mul_inv]

end QOU.FluidDynamics.EnstrophyOrderParameter
