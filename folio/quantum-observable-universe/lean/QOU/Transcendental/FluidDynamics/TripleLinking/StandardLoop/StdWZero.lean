import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RIAdd
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RIZero
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RKZero

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `stdW_zero`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `stdW_zero`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma stdW_zero (t : ℝ) {u : ℝ} (h : u ≤ 1 / 6) : stdW u t = 1 := by
  rw [stdW, isSmoothStep_riseA.zero h, isSmoothStep_riseB.zero (h.trans (by norm_num)), mul_zero, neg_zero, rK_zero, mul_one, mul_one, rI_add, rI_add, add_neg_cancel, add_neg_cancel,
    rI_zero, mul_one]

end QOU.TripleLinking
