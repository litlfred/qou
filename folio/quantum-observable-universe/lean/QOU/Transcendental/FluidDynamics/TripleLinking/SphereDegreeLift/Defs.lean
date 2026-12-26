import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle
import QOU.Transcendental.MathlibExt.CechChernGoodCoverLift.ExistsContinuousRealLiftOfContractible

/-!
# Homotopies of maps into the 2-sphere lift to the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift`.

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The rotation that takes the imaginary unit `u` to `v`. -/
noncomputable def rotTo (u v : ℍ[ℝ]) : ℍ[ℝ] := nrmQ (1 - v * u)

end QOU.TripleLinking
