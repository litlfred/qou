import QOU.Transcendental.MathlibExt.FigureEightGrowth.ThetaSide.XiOfNormPos

/-!
# The interpolation on the side where the product is not small: `xiOf_norm_sq`

A step of `ThetaSide`.

Archimedean step: T3 xiOf_norm_sq
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwo_one continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem xiOf_norm_sq (u : ℝ) : ‖xiOf u‖ ^ 2 = u ^ 2 + 4 * Real.pi ^ 2 := by
  rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]; simp; ring

end MathlibExt.FigureEightGrowth
