import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.TendstoMulConstZero

/-!
# `FiveTwoAbelFiveTerm`, step 13 of 16: `tendsto_inner_right_zero`

Split from `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm`. Names and namespaces are unchanged.

Archimedean step: `tendsto_inner_right_zero`
-/

set_option autoImplicit false

namespace FiveTwoAbelFiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology
variable {x y : ℝ}

theorem tendsto_inner_right_zero (_hy0 : 0 < y) :
    Tendsto (fun t : ℝ => y * (1 - t) / (1 - t * y)) (𝓝[>] (0 : ℝ)) (𝓝 y) := by
  have hc : ContinuousAt (fun t : ℝ => y * (1 - t) / (1 - t * y)) 0 := by
    apply ContinuousAt.div
    · exact (continuous_const.mul (continuous_const.sub continuous_id)).continuousAt
    · exact (continuous_const.sub (continuous_id.mul continuous_const)).continuousAt
    · norm_num
  have := hc.tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Ioi (0 : ℝ)))
  simpa using this

end FiveTwoAbelFiveTerm
