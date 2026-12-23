import QOU.Transcendental.HyperbolicVolume.Generators.SmulHJm

set_option autoImplicit false

/-!
# SL₂(ℂ) preserves hyperbolic volume: `VolPres.comp`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Generators`.

Archimedean step: T3 `VolPres.comp`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-! ### Every `g ∈ SL₂(ℂ)` preserves volume -/

/-- A map of `H³` preserving the volume of every set. -/
def VolPres (f : H3 → H3) : Prop := ∀ S : Set H3, H3.vol (f '' S) = H3.vol S

theorem VolPres.comp {f h : H3 → H3} (hf : VolPres f) (hh : VolPres h) : VolPres (f ∘ h) :=
  fun S => by rw [image_comp, hf, hh]

end QOU.HyperbolicVolume
