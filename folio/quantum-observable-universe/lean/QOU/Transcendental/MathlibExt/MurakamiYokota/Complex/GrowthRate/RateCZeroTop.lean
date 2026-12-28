import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.GrowthRate.RateCZero

/-!
# The growth rate for small parameters: `rateC_zero_top`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `rateC_zero_top`
-/

set_option autoImplicit false

open Complex Filter Topology Set ClausenFunctionMathlibFiller
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo continuousOn_cLiTwo_closedBall)

namespace MathlibExt.MurakamiYokota

/-- The largest growth rate at `u = 0`. -/
noncomputable def topRate : ℝ := Cl_2 (Real.pi / 3) / Real.pi

theorem rateC_zero_top : rateC 0 ((5 * Real.pi / 3 : ℝ) * I) = topRate := by
  rw [rateC_zero, topRate, ← QOU.Knot.Cl_2_two_pi_sub]
  congr 2; ring

end MathlibExt.MurakamiYokota
