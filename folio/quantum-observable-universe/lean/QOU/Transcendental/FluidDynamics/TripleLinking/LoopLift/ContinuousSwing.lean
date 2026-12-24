import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.Defs

/-!
# Lifts of families of loops in the complement of two curves: `continuous_swing`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift`.

Archimedean step: T2 `continuous_swing`

-- Ref: [dgkmsv2009] §3 and §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma continuous_swing : Continuous swing := by unfold swing; fun_prop

end QOU.TripleLinking
