import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OffAxis.CLiTwoExtExp

/-!
# The limit off the imaginary axis: `expoC_saddle`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `expoC_saddle`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_bar_symmetric habiroTerm)
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

/-- The value of the exponent at the saddle point. -/
theorem expoC_saddle (u : ℂ) : expoC u (saddle u) =
    u * (phiC u + 2 * Real.pi * I) + cLiTwo (exp (-phiC u - u)) - cLiTwo (exp (phiC u - u)) := by
  have e1 : exp (-saddle u - u) = exp (-phiC u - u) := by
    rw [saddle, show -(phiC u + 2 * Real.pi * I) - u = (-phiC u - u) - 2 * Real.pi * I by ring,
      Complex.exp_periodic.sub_eq]
  have e2 : exp (saddle u - u) = exp (phiC u - u) := by
    rw [saddle, show phiC u + 2 * Real.pi * I - u = (phiC u - u) + 2 * Real.pi * I by ring,
      Complex.exp_periodic]
  rw [expoC, e1, e2, saddle]

end MathlibExt.MurakamiYokota
