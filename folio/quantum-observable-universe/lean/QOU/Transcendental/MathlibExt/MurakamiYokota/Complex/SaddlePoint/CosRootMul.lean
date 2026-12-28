import QOU.Transcendental.MathlibExt.FigureEightGrowth.MurakamiTheorem.HalfPowSq
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# The saddle point: `cosRoot_mul`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `cosRoot_mul`
-/

set_option autoImplicit false

open Complex Filter Topology Set

namespace MathlibExt.MurakamiYokota

/-- `z(u) + i √(1 - z(u)²)` with `z(u) = cosh u - 1/2`. -/
noncomputable def cosRoot (u : ℂ) : ℂ :=
  (cosh u - 1 / 2) + I * (1 - (cosh u - 1 / 2) ^ 2) ^ (1 / 2 : ℂ)

/-- The branch of `arccosh (cosh u - 1/2)` with the value `-πi/3` at `u = 0`. -/
noncomputable def phiC (u : ℂ) : ℂ := -log (cosRoot u)

theorem cosRoot_mul (u : ℂ) :
    cosRoot u * ((cosh u - 1 / 2) - I * (1 - (cosh u - 1 / 2) ^ 2) ^ (1 / 2 : ℂ)) = 1 := by
  have h := MathlibExt.FigureEightGrowth.half_pow_sq (1 - (cosh u - 1 / 2) ^ 2)
  rw [cosRoot]
  linear_combination h - ((1 - (cosh u - 1 / 2) ^ 2) ^ (1 / 2 : ℂ)) ^ 2 * I_sq

end MathlibExt.MurakamiYokota
