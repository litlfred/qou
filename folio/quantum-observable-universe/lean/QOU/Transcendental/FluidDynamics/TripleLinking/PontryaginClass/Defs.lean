import QOU.Core.TripleLinking.QuaternionCoordinates
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkInvariants
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- A linear map from coordinates to quaternions. -/
noncomputable def qI : E3 →L[ℝ] ℍ[ℝ] := LinearMap.toContinuousLinearMap
  { toFun := quatI, map_add' := fun u v => by ext <;> simp [quatI], map_smul' := fun c v => by ext <;> simp [quatI] }

/-- A linear map from coordinates to quaternions. -/
noncomputable def qF : E4 →L[ℝ] ℍ[ℝ] := LinearMap.toContinuousLinearMap
  { toFun := fun x => quatF (WithLp.ofLp x), map_add' := fun u v => by ext <;> simp [quatF], map_smul' := fun c v => by ext <;> simp [quatF] }

end QOU.TripleLinking
