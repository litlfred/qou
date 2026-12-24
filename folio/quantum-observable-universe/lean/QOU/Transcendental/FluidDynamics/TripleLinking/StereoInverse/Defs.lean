import QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- The square of the length. -/
def sqL (y : E3) : ℝ := y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2

/-- The vector of the inverse stereographic projection. -/
noncomputable def unstV (p : E4) (y : E3) : E4 := (sqL y + 1)⁻¹ • ((2 : ℝ) • frame (-p) (WithLp.toLp 2 y) + (sqL y - 1) • p)

end QOU.TripleLinking
