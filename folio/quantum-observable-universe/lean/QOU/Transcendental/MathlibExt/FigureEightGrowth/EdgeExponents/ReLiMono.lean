import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents.ContinuousOnReLi

/-!
# The exponents on the edges: `reLi_mono`

A step of `EdgeExponents`.

Archimedean step: T3 reLi_mono
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem reLi_mono : MonotoneOn reLi (Iic 0) := by
  refine monotoneOn_of_deriv_nonneg (convex_Iic 0) continuousOn_reLi (fun t ht => ?_) fun t ht => ?_
  · rw [interior_Iic] at ht; exact (hasDerivAt_reLi ht).differentiableAt.differentiableWithinAt
  · rw [interior_Iic] at ht
    rw [(hasDerivAt_reLi ht).deriv]
    have h1 : Real.exp t < 1 := Real.exp_lt_one_iff.2 ht
    have := Real.exp_pos t
    have := Real.log_nonpos (x := 1 - Real.exp t) (by linarith) (by linarith)
    linarith

end MathlibExt.FigureEightGrowth
