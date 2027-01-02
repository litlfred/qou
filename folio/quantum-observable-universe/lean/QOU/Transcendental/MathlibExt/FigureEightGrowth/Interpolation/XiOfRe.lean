import QOU.Transcendental.MathlibExt.FigureEightGrowth.ThetaBound
import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction

/-!
# An interpolation of the partial products: `xiOf_re`

A step of `Interpolation`.

Archimedean step: T3 xiOf_re
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

/-- `ξ = u + 2πi` -/
noncomputable def xiOf (u : ℝ) : ℂ := u + 2 * Real.pi * I

@[simp] theorem xiOf_re (u : ℝ) : (xiOf u).re = u := by simp [xiOf]

end MathlibExt.FigureEightGrowth
