import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.Defs

/-!
# Lifts of families of loops in the complement of two curves: `swing_zero`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift`.

Archimedean step: T2 `swing_zero`

-- Ref: [dgkmsv2009] §3 and §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma swing_zero : swing 0 = 0 := by simp [swing]

end QOU.TripleLinking
