import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.Defs

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: `one`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

Archimedean step: T2 `one`

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma IsDegree.one (hD : IsDegree D) : D (fun _ => 1) = 0 := by
  have := hD.mul UMap.one UMap.one
  simp only [one_mul] at this
  linarith

end QOU.TripleLinking
