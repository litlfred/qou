import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.TendstoRogersLZero

/-!
# `FiveTwoAbelFiveTerm`, step 11 of 16: `tendsto_rogersL_comp_zero`

Split from `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm`. Names and namespaces are unchanged.

Archimedean step: `tendsto_rogersL_comp_zero`
-/

set_option autoImplicit false

namespace FiveTwoAbelFiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology
variable {x y : ℝ}

/-- An inner argument that vanishes at `0⁺` and stays positive there. -/
theorem tendsto_rogersL_comp_zero {g : ℝ → ℝ}
    (hg : Tendsto g (𝓝[>] (0 : ℝ)) (𝓝[>] (0 : ℝ))) :
    Tendsto (fun t => rogersL (g t)) (𝓝[>] (0 : ℝ)) (𝓝 0) :=
  tendsto_rogersL_zero.comp hg

end FiveTwoAbelFiveTerm
