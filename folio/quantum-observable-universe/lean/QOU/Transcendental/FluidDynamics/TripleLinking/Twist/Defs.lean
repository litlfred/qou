import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- `G` is homotopic to `w G' w̄` for a map `w` of degree `n`. -/
def IsConjTwist (D : (E3 → ℍ[ℝ]) → ℤ) (G G' : E3 → ℍ[ℝ]) (n : ℤ) : Prop := ∃ w, UMap w ∧ D w = n ∧ IHtp G fun x => w x * G' x * star (w x)

end QOU.TripleLinking
