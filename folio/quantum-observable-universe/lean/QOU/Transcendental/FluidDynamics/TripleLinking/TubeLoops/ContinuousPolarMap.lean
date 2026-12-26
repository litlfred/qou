import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.Structure

/-!
# Small loops around a curve: `continuous_polarMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops`.

Archimedean step: T2 `continuous_polarMap`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

namespace Tube

variable {K : Set E3} {x₀ : E3} (t : Tube K x₀)

lemma continuous_polarMap : Continuous t.polarMap := by
  refine Continuous.subtype_mk ?_ _
  have h1 : Continuous fun q : t.Q => t.g q.1.1 := t.cont.comp_continuous (by fun_prop) fun q => q.2.1
  unfold polarPt
  fun_prop

end Tube

end QOU.TripleLinking
