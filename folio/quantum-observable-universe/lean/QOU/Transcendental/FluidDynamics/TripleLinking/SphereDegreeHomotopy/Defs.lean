import QOU.Core.TripleLinking.RotatingCircle
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul

/-!
# The degree of maps into the 3-sphere is a homotopy invariant: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy`.

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The square root of a unit quaternion. -/
noncomputable def sqrtQ (q : ℍ[ℝ]) : ℍ[ℝ] := nrmQ (1 + q)

end QOU.TripleLinking
