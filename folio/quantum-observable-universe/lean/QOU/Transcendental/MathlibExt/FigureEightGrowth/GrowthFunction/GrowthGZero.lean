import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.HasDerivAtGrowthG

/-!
# The growth function on the imaginary axis: `growthG_zero`

A step of `GrowthFunction`.

Archimedean step: T3 growthG_zero
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem growthG_zero (hu : 0 < u) : growthG u 0 = 0 := by
  have h : (cLiTwo (exp (-u + (0 : ℝ) * I))).im = 0 := by
    have := cLiTwo_conj (exp (-u + (0 : ℝ) * I))
    have e : conj (exp (-u + (0 : ℝ) * I)) = exp (-u + (0 : ℝ) * I) := by
      rw [← Complex.exp_conj]; simp
    rw [e] at this
    exact Complex.conj_eq_iff_im.1 this.symm
  unfold growthG; rw [h]; ring

end MathlibExt.FigureEightGrowth
