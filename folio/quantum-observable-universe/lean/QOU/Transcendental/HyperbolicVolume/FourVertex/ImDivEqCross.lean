import QOU.Transcendental.HyperbolicVolume.FourVertex.VolIdealTetInftyPos

set_option autoImplicit false

/-!
# Ideal tetrahedra with four finite vertices: `im_div_eq_cross`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FourVertex`.

Archimedean step: T3 `im_div_eq_cross`
-/

open MeasureTheory Set Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

theorem im_div_eq_cross (d2 d3 : ℂ) : (d3 / d2).im = cross d2 d3 / Complex.normSq d2 := by
  rw [Complex.div_im, cross_eq]; ring

end QOU.HyperbolicVolume
