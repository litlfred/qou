import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.NormSqOneSubExp

/-!
# The growth function on the imaginary axis: `hasDerivAt_growthG`

A step of `GrowthFunction`.

Archimedean step: T3 hasDerivAt_growthG
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem hasDerivAt_growthG (hu : 0 < u) (y : ℝ) :
    HasDerivAt (growthG u) (Real.log (2 * Real.cosh u - 2 * Real.cos y)) y := by
  have h2 : HasDerivAt (fun y : ℝ => (-(u : ℂ) + y * I)) I y := by
    simpa using ((hasDerivAt_id y).ofReal_comp.mul_const I).const_add (-(u : ℂ))
  have h3 := (hasDerivAt_cLiTwo_exp (w := -u + y * I) (by simpa using hu)).comp y h2
  have h4 := Complex.imCLM.hasFDerivAt.comp_hasDerivAt y h3
  have h5 := ((hasDerivAt_id y).const_mul u).sub (h4.const_mul 2)
  refine HasDerivAt.congr_deriv (f := growthG u) h5 ?_
  have hn : 0 < ‖1 - exp (-u + y * I)‖ := by
    have := two_cosh_sub_pos hu y
    rw [← normSq_one_sub_exp] at this
    by_contra h
    have h0 : ‖1 - exp (-u + y * I)‖ = 0 := le_antisymm (not_lt.1 h) (norm_nonneg _)
    rw [h0] at this; simp at this
  rw [← normSq_one_sub_exp, Real.log_mul (Real.exp_pos _).ne' (by positivity), Real.log_exp,
    Real.log_pow, ← Complex.log_re]
  simp

end MathlibExt.FigureEightGrowth
