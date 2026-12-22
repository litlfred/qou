import QOU.Transcendental.MathlibExt.FiveTwoRogersReflection
import QOU.Transcendental.MathlibExt.FiveTwoRogersReflection.RogersLDerivSymm
import MathlibExt.FiveTwoFiveTermArguments
import MathlibExt.FiveTwoRogersExtend
import QOU.Core.PolylogArgumentAlgebra

/-!
# `FiveTwoAbelFiveTerm`, step 1 of 16: `log_inner_left`

Split from `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm`. Names and namespaces are unchanged.

Archimedean step: `log_inner_left`
-/

set_option autoImplicit false



namespace FiveTwoAbelFiveTerm

/-! The algebraic lemmas of this file live in `QOU.Core.PolylogArgumentAlgebra`, over a
commutative ring with each denominator given with an explicit inverse; they are
re-exported here. The field forms used below are read off with `div_eq_mul_inv`. -/
export QOU.Core.PolylogArgumentAlgebra (one_sub_mul_pos inner_left_pos inner_left_lt_one inner_right_pos
  inner_right_lt_one root_bounds root_of_mul_one_sub_eq_one root_of_mul_eq_sub_one)

open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology

variable {x y : ℝ}

/-! ### The two inner arguments, and that they stay in `(0,1)` -/

/-! ### The log splittings

Everything the chain rule produces is a `log` of a product or quotient of
`x, 1-x, y, 1-y, 1-xy`. These are the splittings, and they are where the
positivity hypotheses are actually used. -/

theorem log_inner_left (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    Real.log (x * (1 - y) / (1 - x * y))
      = Real.log x + Real.log (1 - y) - Real.log (1 - x * y) := by
  have hd := one_sub_mul_pos hx0 hx1 hy0 hy1
  rw [Real.log_div (ne_of_gt (mul_pos hx0 (by linarith))) (ne_of_gt hd),
    Real.log_mul (ne_of_gt hx0) (by linarith)]

end FiveTwoAbelFiveTerm
