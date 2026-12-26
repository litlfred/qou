import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.TendstoRogersLCompZero

/-!
# `FiveTwoAbelFiveTerm`, step 12 of 16: `tendsto_mul_const_zero`

Split from `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm`. Names and namespaces are unchanged.

Archimedean step: `tendsto_mul_const_zero`
-/

set_option autoImplicit false

namespace FiveTwoAbelFiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology
variable {x y : ℝ}

theorem tendsto_mul_const_zero (hy0 : 0 < y) :
    Tendsto (fun t : ℝ => t * y) (𝓝[>] (0 : ℝ)) (𝓝[>] (0 : ℝ)) := by
  apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
  · have : Continuous (fun t : ℝ => t * y) := continuous_id.mul continuous_const
    simpa using (this.tendsto (0 : ℝ)).mono_left nhdsWithin_le_nhds
  · filter_upwards [self_mem_nhdsWithin] with t ht
    exact mul_pos ht hy0

end FiveTwoAbelFiveTerm
