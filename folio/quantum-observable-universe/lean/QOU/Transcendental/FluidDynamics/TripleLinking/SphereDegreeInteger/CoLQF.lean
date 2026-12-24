import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.Defs

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer: `coL_qF`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger`.

Archimedean step: T2 `coL_qF`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

lemma coL_qF (x : E4) : coL (qF x) = x := by
  ext i; fin_cases i <;> rfl

end QOU.TripleLinking
