import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `rI_zero`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `rI_zero`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma rI_zero : rotIQ 0 = 1 := by simp [rotIQ, circ]

end QOU.TripleLinking
