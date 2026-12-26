import QOU.Transcendental.HyperbolicVolume.Generators.VolPresSmulHMul

set_option autoImplicit false

/-!
# SL₂(ℂ) preserves hyperbolic volume: `volPres_Tm`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Generators`.

Archimedean step: T3 `volPres_Tm`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem volPres_Tm (b : ℂ) : VolPres (smulH (Tm b)) := by
  have : smulH (Tm b) = transH b := funext (smulH_Tm b)
  rw [this]
  exact vol_image_transH b

end QOU.HyperbolicVolume
