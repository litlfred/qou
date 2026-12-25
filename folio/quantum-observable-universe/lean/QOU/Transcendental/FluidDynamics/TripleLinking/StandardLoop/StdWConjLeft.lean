import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.ConjMul
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RIAdd
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RIConj
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RIUi
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RIZero
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RKConj
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RKZero

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `stdW_conj_left`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `stdW_conj_left`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma stdW_conj_left (t : ℝ) {u : ℝ} (h : u ≤ 2 / 3) : stdW u t * ui * star (stdW u t) = sphPt (π * riseA u) (2 * π * t) := by
  rw [stdW, isSmoothStep_riseB.zero h, mul_zero, neg_zero, rK_zero, mul_one, rI_add, add_neg_cancel, rI_zero, mul_one, conj_mul, rI_ui, conj_mul, rK_conj, rI_conj]
  congr 1 <;> ring

end QOU.TripleLinking
