import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.CosSaddleAngle

/-!
# The growth function on the imaginary axis: `saddleAngle_mem`

A step of `GrowthFunction`.

Archimedean step: T3 saddleAngle_mem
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

theorem saddleAngle_mem : saddleAngle u ∈ Ioo 0 (Real.pi / 3) := by
  have h1 := Real.one_lt_cosh.2 hu.ne'
  have h2 := cos_saddleAngle hu hu1
  refine ⟨Real.arccos_pos.2 (by linarith), ?_⟩
  by_contra h
  have := Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) (Real.arccos_le_pi _) (not_lt.1 h)
  rw [Real.cos_pi_div_three] at this
  change Real.cos (saddleAngle u) ≤ _ at this
  linarith

end MathlibExt.FigureEightGrowth
