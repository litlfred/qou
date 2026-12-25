import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.IsUIUk

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `norm_rK`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `norm_rK`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma norm_rK (θ : ℝ) : ‖rotKQ θ‖ = 1 := norm_circ isUI_uk.im isUI_uk.unit (cos_sq_add_sin_sq _)

end QOU.TripleLinking
