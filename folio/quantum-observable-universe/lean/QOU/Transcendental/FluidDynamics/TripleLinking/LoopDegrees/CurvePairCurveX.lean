import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.Defs

/-!
# The degrees of the characteristic map along a continuous loop: `curveX`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees`.

Archimedean step: T2 `curveX`

-- Ref: [dgkmsv2009] §2 and Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma CurvePair.curveX {X Y : ℝ → S3} (h : CurvePair X Y) : PerCurve X := ⟨isEmbedding_v.continuous_iff.2 h.smoothX.continuous, h.perX⟩

end QOU.TripleLinking
