import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.HasDerivAtAbelAux

/-!
# `FiveTwoAbelFiveTerm`, step 8 of 16: `abelAux_eq`

Split from `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm`. Names and namespaces are unchanged.

Archimedean step: `abelAux_eq`
-/

set_option autoImplicit false

namespace FiveTwoAbelFiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology
variable {x y : ℝ}

theorem abelAux_eq (hy0 : 0 < y) (hy1 : y < 1) {a b : ℝ}
    (ha : a ∈ Set.Ioo (0 : ℝ) 1) (hb : b ∈ Set.Ioo (0 : ℝ) 1) :
    abelAux y a = abelAux y b := by
  refine IsOpen.is_const_of_deriv_eq_zero isOpen_Ioo isPreconnected_Ioo ?_ ?_ ha hb
  · intro z hz
    exact (hasDerivAt_abelAux hz.1 hz.2 hy0 hy1).differentiableAt.differentiableWithinAt
  · intro z hz
    exact (hasDerivAt_abelAux hz.1 hz.2 hy0 hy1).deriv

end FiveTwoAbelFiveTerm
