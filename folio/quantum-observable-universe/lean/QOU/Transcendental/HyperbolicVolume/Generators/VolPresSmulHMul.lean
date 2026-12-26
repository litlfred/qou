import QOU.Transcendental.HyperbolicVolume.Generators.VolPresComp

set_option autoImplicit false

/-!
# SL₂(ℂ) preserves hyperbolic volume: `volPres_smulH_mul`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Generators`.

Archimedean step: T3 `volPres_smulH_mul`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem volPres_smulH_mul {g h : SL2} (hg : VolPres (smulH g)) (hh : VolPres (smulH h)) :
    VolPres (smulH (g * h)) := by
  have : smulH (g * h) = smulH g ∘ smulH h := funext (smulH_mul g h)
  rw [this]; exact hg.comp hh

end QOU.HyperbolicVolume
