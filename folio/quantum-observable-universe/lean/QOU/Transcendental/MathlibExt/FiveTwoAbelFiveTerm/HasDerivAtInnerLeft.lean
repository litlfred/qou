import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.LogOneSubInnerRight

/-!
# `FiveTwoAbelFiveTerm`, step 5 of 16: `hasDerivAt_inner_left`

Split from `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm`. Names and namespaces are unchanged.

Archimedean step: `hasDerivAt_inner_left`
-/

set_option autoImplicit false

namespace FiveTwoAbelFiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology
variable {x y : ℝ}

theorem hasDerivAt_inner_left (hd : 1 - x * y ≠ 0) :
    HasDerivAt (fun t : ℝ => t * (1 - y) / (1 - t * y)) ((1 - y) / (1 - x * y) ^ 2) x := by
  have hn : HasDerivAt (fun t : ℝ => t * (1 - y)) (1 - y) x := by
    simpa using (hasDerivAt_id x).mul_const (1 - y)
  have hdd : HasDerivAt (fun t : ℝ => 1 - t * y) (-y) x := by
    simpa using ((hasDerivAt_id x).mul_const y).const_sub 1
  have h := hn.div hdd hd
  convert h using 1
  field_simp
  ring

end FiveTwoAbelFiveTerm
