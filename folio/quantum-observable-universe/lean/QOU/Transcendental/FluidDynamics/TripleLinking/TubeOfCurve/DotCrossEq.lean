import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.Defs

/-!
# The circle around a regular curve has the linking number one: `dot_cross_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve`.

Archimedean step: T2 `dot_cross_eq`

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

/-- The dot product with a vector product. -/
lemma dot_cross_eq (a b c : E3) : a ⬝ᵥ (crossProduct b c) = det3 a b c := by
  simp [crossProduct, dotProduct, Fin.sum_univ_three, det3]

end QOU.TripleLinking
