import QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation

/-!
# The degrees of the characteristic map along a continuous loop: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees`.

-- Ref: [dgkmsv2009] §2 and Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Two disjoint smooth closed curves of period `1`. -/
structure CurvePair (X Y : ℝ → S3) : Prop where
  smoothX : ContDiff ℝ 1 fun s => (X s).v
  smoothY : ContDiff ℝ 1 fun s => (Y s).v
  perX : ∀ s, X (s + 1) = X s
  perY : ∀ s, Y (s + 1) = Y s
  disj : ∀ s t, X s ≠ Y t

/-- The complement of the two curves. -/
def Off (X Y : ℝ → S3) : Set S3 := {z | (∀ s, X s ≠ z) ∧ ∀ s, Y s ≠ z}

end QOU.TripleLinking
