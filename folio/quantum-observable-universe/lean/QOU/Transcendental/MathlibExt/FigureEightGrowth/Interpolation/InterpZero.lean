import QOU.Transcendental.MathlibExt.FigureEightGrowth.Interpolation.OneSubExpNe

/-!
# An interpolation of the partial products: `interp_zero`

A step of `Interpolation`.

Archimedean step: T3 interp_zero
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem interp_zero {u : ℝ} (hu : 0 < u) {h : ℂ} (hh : 0 < h.re) : interp u h 0 = 1 := by
  unfold interp
  have h1 := qPochInf_eq_mul_shift (exp (0 - u)) (norm_exp_neg_lt hh)
  have h2 : qPochInf (exp (-0 - u - h)) (exp (-h)) ≠ 0 :=
    qPochInf_ne_zero hh (by simp; linarith)
  have e : exp (0 - u) * exp (-h) = exp (-0 - u - h) := by rw [← Complex.exp_add]; congr 1; ring
  rw [h1, e, zero_sub, mul_zero, zero_div, Complex.exp_zero, one_mul]
  exact div_self (mul_ne_zero (one_sub_exp_ne hu) h2)

end MathlibExt.FigureEightGrowth
