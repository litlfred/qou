import Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import QOU.Transcendental.FluidDynamics.TripleLinking.AreaCount
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereAverage

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger`.

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

/-- The coordinates of a quaternion, as a linear isometry. -/
noncomputable def coL : ℍ[ℝ] ≃ₗᵢ[ℝ] E4 := Quaternion.linearIsometryEquivTuple

/-- The last three coordinates. -/
noncomputable def tailL : E4 →L[ℝ] E3 := ContinuousLinearMap.pi fun i => EuclideanSpace.proj i.succ

/-- The cone over a map into the 3-sphere. -/
noncomputable def coneM (f : E3 → ℍ[ℝ]) (q : E4) : E4 := q 0 • coL (f (tailL q))

/-- The derivative of the cone. -/
noncomputable def coneD (f : E3 → ℍ[ℝ]) (q : E4) : E4 →L[ℝ] E4 :=
  q 0 • (coL.toContinuousLinearEquiv : ℍ[ℝ] →L[ℝ] E4).comp ((fderiv ℝ f (tailL q)).comp tailL) + (EuclideanSpace.proj 0 : E4 →L[ℝ] ℝ).smulRight (coL (f (tailL q)))

end QOU.TripleLinking
