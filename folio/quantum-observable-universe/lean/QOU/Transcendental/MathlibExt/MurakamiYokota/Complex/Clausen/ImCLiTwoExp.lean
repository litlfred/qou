import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2Series
import QOU.Transcendental.BraidKnotOctonion.Clausen.Cl2TwoPiSub
import QOU.Transcendental.BraidKnotOctonion.Clausen.ContinuousCl2
import QOU.Transcendental.QCalculus.ComplexDilogarithm

/-!
# The maximum of the Clausen function: `im_cLiTwo_exp`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `im_cLiTwo_exp`
-/

set_option autoImplicit false

open Filter Topology Set ClausenFunctionMathlibFiller

namespace MathlibExt.MurakamiYokota

theorem im_cLiTwo_exp (y : ℝ) :
    (QOU.MathlibExt.cLiTwo (Complex.exp (y * Complex.I))).im = Cl_2 y := by
  have hs : Summable fun k : ℕ => Complex.exp (y * Complex.I) ^ (k + 1) / ((k : ℂ) + 1) ^ 2 := by
    refine .of_norm ?_
    have h := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 (by norm_num : 1 < 2))
    refine h.congr fun k => ?_
    rw [norm_div, norm_pow, Complex.norm_exp_ofReal_mul_I, one_pow, norm_pow,
      show (k : ℂ) + 1 = ((k + 1 : ℕ) : ℂ) by push_cast; rfl, Complex.norm_natCast]
  unfold QOU.MathlibExt.cLiTwo Cl_2
  rw [Complex.im_tsum hs]
  refine tsum_congr fun k => ?_
  rw [← Complex.exp_nat_mul, show ((k + 1 : ℕ) : ℂ) * (y * Complex.I) =
      (((k + 1) * y : ℝ) : ℂ) * Complex.I by push_cast; ring,
    show ((k : ℂ) + 1) ^ 2 = (((k + 1) ^ 2 : ℝ) : ℂ) by push_cast; rfl,
    Complex.div_ofReal_im, Complex.exp_ofReal_mul_I_im]

end MathlibExt.MurakamiYokota
