import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.Structure2

/-!
# Small loops around a curve: `ringPath_apply`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops`.

Archimedean step: T2 `ringPath_apply`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

namespace Tube

variable {K : Set E3} {x₀ : E3} (t : Tube K x₀)

lemma ringPath_apply (ρ : Ioo 0 t.r₀) (s : unitInterval) :
    (t.ringPath ρ s : E3) = x₀ + (ρ * cos (π + 2 * π * s)) • t.N + (ρ * sin (π + 2 * π * s)) • t.M := by
  show t.g 0 + _ + _ = _
  rw [t.g_zero]; rfl

end Tube

end QOU.TripleLinking
