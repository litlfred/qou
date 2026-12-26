import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RIAdd
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RIZero

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `stdW_one`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `stdW_one`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma stdW_one (t : ℝ) {u : ℝ} (h : 5 / 6 ≤ u) : stdW u t = rotIQ (-(2 * π * t)) := by
  have hk : rotKQ (π / 2) = uk := by simp [rotKQ, circ]
  have hk' : rotKQ (-(π / 2)) = -uk := by simp [rotKQ, circ]
  have c : rotIQ (-(π * t)) * (rotIQ (2 * π * t) * -uk) = rotIQ (π * t) * -uk := by rw [← mul_assoc, rI_add]; congr 2; ring
  have d : uk * (rotIQ (π * t) * -uk) = rotIQ (-(π * t)) := by
    ext <;> simp [rotIQ, uk, ui, circ]
  rw [stdW, isSmoothStep_riseA.one ((by norm_num : (1 : ℝ) / 3 ≤ 5 / 6).trans h), isSmoothStep_riseB.one h, mul_one, hk, hk']
  calc _ = rotIQ (π * t) * (uk * (rotIQ (-(π * t)) * (rotIQ (2 * π * t) * -uk))) * rotIQ (-(2 * π * t)) := by noncomm_ring
    _ = _ := by rw [c, d, rI_add, add_neg_cancel, rI_zero, one_mul]

end QOU.TripleLinking
