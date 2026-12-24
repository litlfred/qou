import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.LogOneSubInnerLeft

/-!
# `FiveTwoAbelFiveTerm`, step 3 of 16: `log_inner_right`

Split from `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm`. Names and namespaces are unchanged.

Archimedean step: `log_inner_right`
-/

set_option autoImplicit false

namespace FiveTwoAbelFiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology
variable {x y : ℝ}

theorem log_inner_right (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    Real.log (y * (1 - x) / (1 - x * y))
      = Real.log y + Real.log (1 - x) - Real.log (1 - x * y) := by
  have hd := one_sub_mul_pos hx0 hx1 hy0 hy1
  rw [Real.log_div (ne_of_gt (mul_pos hy0 (by linarith))) (ne_of_gt hd),
    Real.log_mul (ne_of_gt hy0) (by linarith)]

end FiveTwoAbelFiveTerm
