import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.DetConeD

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer: `continuous_det_coneD`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger`.

Archimedean step: T2 `continuous_det_coneD`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

lemma continuous_det_coneD {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (h1 : ∀ x, ‖f x‖ = 1) : Continuous fun q => (coneD f q).det := by
  simp only [det_coneD hf h1]
  exact ((EuclideanSpace.proj 0 : E4 →L[ℝ] ℝ).continuous.pow 3).mul ((continuous_volPull hf).comp tailL.continuous)

end QOU.TripleLinking
