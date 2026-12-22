import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.LogInnerRight

/-!
# `FiveTwoAbelFiveTerm`, step 4 of 16: `log_one_sub_inner_right`

Split from `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm`. Names and namespaces are unchanged.

Archimedean step: `log_one_sub_inner_right`
-/

set_option autoImplicit false

namespace FiveTwoAbelFiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology
variable {x y : ℝ}

theorem log_one_sub_inner_right (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    Real.log (1 - y * (1 - x) / (1 - x * y))
      = Real.log (1 - y) - Real.log (1 - x * y) := by
  have hd := one_sub_mul_pos hx0 hx1 hy0 hy1
  rw [(show 1 - y * (1 - x) / (1 - x * y) = (1 - y) / (1 - x * y) by
      simpa only [div_eq_mul_inv] using QOU.Core.PolylogArgumentAlgebra.one_sub_inner_right (mul_inv_cancel₀ (ne_of_gt hd))),
    Real.log_div (by linarith) (ne_of_gt hd)]

/-! ### Derivatives of the two inner arguments -/

end FiveTwoAbelFiveTerm
