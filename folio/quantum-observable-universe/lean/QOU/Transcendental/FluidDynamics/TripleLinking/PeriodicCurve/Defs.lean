import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass

/-!
# The characteristic map along three closed curves: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicCurve`.

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A closed curve in the 3-sphere of period `1`, as a continuous periodic map. -/
structure PerCurve (c : ℝ → S3) : Prop where
  cont : Continuous c
  per : ∀ s, c (s + 1) = c s

/-- The characteristic map along three curves, as a map into the unit imaginary quaternions. -/
noncomputable def charQ (X Y c : ℝ → S3) (x : E3) : ℍ[ℝ] := qI (charMap (X (x 0)) (Y (x 1)) (c (x 2)))

end QOU.TripleLinking
