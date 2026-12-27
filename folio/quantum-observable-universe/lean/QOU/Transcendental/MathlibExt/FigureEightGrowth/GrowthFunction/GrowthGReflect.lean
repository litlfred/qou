import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.GrowthGZero

/-!
# The growth function on the imaginary axis: `growthG_reflect`

A step of `GrowthFunction`.

Archimedean step: T3 growthG_reflect
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem growthG_reflect (u y : ℝ) : growthG u (2 * Real.pi - y) = 2 * Real.pi *
    u - growthG u y := by
  have e : exp (-u + (2 * Real.pi - y : ℝ) * I) = conj (exp (-u + y * I)) := by
    rw [← Complex.exp_conj]
    have : (-u + (2 * Real.pi - y : ℝ) * I : ℂ) = conj (-u + y * I : ℂ) + 2 * Real.pi * I := by
      simp; ring
    rw [this, Complex.exp_periodic]
  unfold growthG
  rw [e, cLiTwo_conj, Complex.conj_im]; ring

end MathlibExt.FigureEightGrowth
