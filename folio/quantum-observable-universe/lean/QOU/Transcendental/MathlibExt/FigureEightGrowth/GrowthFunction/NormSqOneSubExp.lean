import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.TwoCoshSubPos

/-!
# The growth function on the imaginary axis: `normSq_one_sub_exp`

A step of `GrowthFunction`.

Archimedean step: T3 normSq_one_sub_exp
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem normSq_one_sub_exp (u y : ℝ) :
    Real.exp u * ‖1 - exp (-u + y * I)‖ ^ 2 = 2 * Real.cosh u - 2 * Real.cos y := by
  rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
  have h1 : (1 - exp (-u + y * I)).re = 1 - Real.exp (-u) * Real.cos y := by
    simp [Complex.exp_re]
  have h2 : (1 - exp (-u + y * I)).im = - (Real.exp (-u) * Real.sin y) := by
    simp [Complex.exp_im]
  have h3 : Real.exp u * Real.exp (-u) = 1 := by rw [← Real.exp_add]; simp
  rw [h1, h2, Real.cosh_eq]
  linear_combination (Real.exp (-u) - 2 * Real.cos y) * h3 + Real.exp u * Real.exp (-u) ^ 2 *
      Real.sin_sq_add_cos_sq y

end MathlibExt.FigureEightGrowth
