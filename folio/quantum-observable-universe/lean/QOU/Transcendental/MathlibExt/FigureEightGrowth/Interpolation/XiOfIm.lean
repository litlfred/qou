import QOU.Transcendental.MathlibExt.FigureEightGrowth.Interpolation.XiOfRe

/-!
# An interpolation of the partial products: `xiOf_im`

A step of `Interpolation`.

Archimedean step: T3 xiOf_im
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

@[simp] theorem xiOf_im (u : ℝ) : (xiOf u).im = 2 * Real.pi := by simp [xiOf]

end MathlibExt.FigureEightGrowth
