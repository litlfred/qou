import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.GrowthGMono

/-!
# The growth function on the imaginary axis: `growthG_saddle_neg`

A step of `GrowthFunction`.

Archimedean step: T3 growthG_saddle_neg
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

variable (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3)

include hu hu1

theorem growthG_saddle_neg : growthG u (saddleAngle u) < 0 := by
  have hm := saddleAngle_mem hu hu1
  have := growthG_anti hu hu1 ⟨le_rfl, hm.1.le⟩ ⟨hm.1.le, le_rfl⟩ hm.1
  rwa [growthG_zero hu] at this

end MathlibExt.FigureEightGrowth
