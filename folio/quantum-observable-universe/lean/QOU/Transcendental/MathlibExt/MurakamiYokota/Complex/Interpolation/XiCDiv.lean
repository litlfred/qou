import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Interpolation.XiCIm

/-!
# Interpolation of the partial products: `xiC_div`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `xiC_div`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

theorem xiC_div (u : ℂ) (N : ℕ) : (xiC u / N).re = u.re / N ∧
    (xiC u / N).im = (u.im + 2 * Real.pi) / N := by
  rw [← Complex.ofReal_natCast, Complex.div_ofReal_re, Complex.div_ofReal_im, xiC_re, xiC_im]
  exact ⟨rfl, rfl⟩

end MathlibExt.MurakamiYokota
