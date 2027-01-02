import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OnAxis.ExistsTopAngle

/-!
# The limit on the imaginary axis: `rateC_imag`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `rateC_imag`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt)
open BlochWignerLobachevsky (Cl_2_neg)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- The growth rate at the saddle point by the Clausen function. -/
theorem rateC_imag (b y : ℝ) : rateC (b * I) (y * I) =
    (-ClausenFunctionMathlibFiller.Cl_2 (y + b) - ClausenFunctionMathlibFiller.Cl_2 (y - b)) /
      (2 * Real.pi + b) := by
  have e1 : xiC (b * I) = ((2 * Real.pi + b : ℝ) : ℂ) * I := by rw [xiC]; push_cast; ring
  have e2 : ∀ z : ℂ, (z / (((2 * Real.pi + b : ℝ) : ℂ) * I)).re = z.im / (2 * Real.pi + b) :=
    fun z => by
      rw [show z / (((2 * Real.pi + b : ℝ) : ℂ) * I) = (-(z * I)) / ((2 * Real.pi + b : ℝ) : ℂ) by
        rw [div_mul_eq_div_div, div_I]; ring, Complex.div_ofReal_re]
      simp
  rw [rateC, e1, e2, expoC, show (-(y * I) - b * I : ℂ) = ((-(y + b) : ℝ) : ℂ) * I by
    push_cast; ring, show (y * I - b * I : ℂ) = ((y - b : ℝ) : ℂ) * I by push_cast; ring,
    Complex.sub_im, Complex.add_im, im_cLiTwo_exp, im_cLiTwo_exp, Cl_2_neg]
  congr 1
  simp

end MathlibExt.MurakamiYokota
