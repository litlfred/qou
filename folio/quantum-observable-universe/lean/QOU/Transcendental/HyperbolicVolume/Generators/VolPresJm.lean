import QOU.Transcendental.HyperbolicVolume.Generators.VolPresDm

set_option autoImplicit false

/-!
# SL₂(ℂ) preserves hyperbolic volume: `volPres_Jm`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Generators`.

Archimedean step: T3 `volPres_Jm`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem volPres_Jm : VolPres (smulH Jm) := by
  have : smulH Jm = linH negConj one_pos ∘ invH := funext smulH_Jm
  rw [this]
  exact VolPres.comp (vol_image_linH negConj one_pos det_negConj)
    (vol_image_of_inverse invH_invH invH_invH measurable_invH measurable_invH
      (fun S hS => vol_image_invH hS))

end QOU.HyperbolicVolume
