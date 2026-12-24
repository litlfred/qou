import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.HasFDerivAtConeM

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer: `continuous_coneM`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger`.

Archimedean step: T2 `continuous_coneM`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

lemma continuous_coneM {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) : Continuous (coneM f) :=
  continuous_iff_continuousAt.2 fun q => (hasFDerivAt_coneM hf q).continuousAt

end QOU.TripleLinking
