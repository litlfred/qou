import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.Structure

/-!
# Small loops around a curve: `polarMap_deckShift`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops`.

Archimedean step: T2 `polarMap_deckShift`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

namespace Tube

variable {K : Set E3} {x₀ : E3} (t : Tube K x₀)

lemma polarMap_deckShift (n : ℤ) (q : t.Q) : t.polarMap (t.deckShift n q) = t.polarMap q := Subtype.ext (by
  show t.polarPt _ = t.polarPt _
  simp only [polarPt, deckShift, cos_add_int_mul_two_pi, sin_add_int_mul_two_pi])

end Tube

end QOU.TripleLinking
