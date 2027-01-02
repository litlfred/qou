import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OffAxis.ExpoCSaddleEq

/-!
# The limit off the imaginary axis: `phiC_neg`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `phiC_neg`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_bar_symmetric habiroTerm)
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

theorem phiC_neg (u : ℂ) : phiC (-u) = phiC u := by
  simp only [phiC, cosRoot, Complex.cosh_neg]

end MathlibExt.MurakamiYokota
