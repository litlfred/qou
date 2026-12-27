import QOU.Transcendental.MathlibExt.FigureEightGrowth.ThetaSide.ExistsKernelLower

/-!
# The interpolation on the side where the product is not small: `xiOf_norm_pos`

A step of `ThetaSide`.

Archimedean step: T3 xiOf_norm_pos
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwo_one continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem xiOf_norm_pos (hu : 0 < u) : 0 < ‖xiOf u‖ :=
  (show 0 < (xiOf u).re by simpa using hu).trans_le (re_le_norm _)

end MathlibExt.FigureEightGrowth
