import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse.Defs

/-!
# The inverse of the stereographic projection from a point of the 3-sphere: `sqL_nonneg`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse`.

Archimedean step: T2 `sqL_nonneg`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma sqL_nonneg (y : E3) : 0 ≤ sqL y := by unfold sqL; positivity

end QOU.TripleLinking
