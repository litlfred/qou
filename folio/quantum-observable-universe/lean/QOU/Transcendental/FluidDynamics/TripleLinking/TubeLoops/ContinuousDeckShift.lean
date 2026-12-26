import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.Structure

/-!
# Small loops around a curve: `continuous_deckShift`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops`.

Archimedean step: T2 `continuous_deckShift`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

namespace Tube

variable {K : Set E3} {x₀ : E3} (t : Tube K x₀)

lemma continuous_deckShift (n : ℤ) : Continuous (t.deckShift n) := by
  refine Continuous.subtype_mk ?_ _
  fun_prop

end Tube

end QOU.TripleLinking
