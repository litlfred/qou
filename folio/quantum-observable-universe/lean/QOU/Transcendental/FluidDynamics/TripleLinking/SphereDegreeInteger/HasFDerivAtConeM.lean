import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.Defs

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer: `hasFDerivAt_coneM`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger`.

Archimedean step: T2 `hasFDerivAt_coneM`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

lemma hasFDerivAt_coneM {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (q : E4) : HasFDerivAt (coneM f) (coneD f q) q := by
  have h1 : HasFDerivAt (fun q : E4 => coL (f (tailL q))) ((coL.toContinuousLinearEquiv : ℍ[ℝ] →L[ℝ] E4).comp ((fderiv ℝ f (tailL q)).comp tailL)) q :=
    (coL.toContinuousLinearEquiv : ℍ[ℝ] →L[ℝ] E4).hasFDerivAt.comp q ((hf.differentiable one_ne_zero (tailL q)).hasFDerivAt.comp q tailL.hasFDerivAt)
  exact (EuclideanSpace.proj 0 : E4 →L[ℝ] ℝ).hasFDerivAt.smul h1

end QOU.TripleLinking
