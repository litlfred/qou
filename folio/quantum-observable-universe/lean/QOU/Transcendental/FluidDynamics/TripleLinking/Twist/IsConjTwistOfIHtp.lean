import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IsDegreeOne

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: `of_iHtp`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

Archimedean step: T2 `of_iHtp`

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma IsConjTwist.of_iHtp (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} (h : IHtp G G') : IsConjTwist D G G' 0 := ⟨fun _ => 1, UMap.one, hD.one, by simpa using h⟩

end QOU.TripleLinking
