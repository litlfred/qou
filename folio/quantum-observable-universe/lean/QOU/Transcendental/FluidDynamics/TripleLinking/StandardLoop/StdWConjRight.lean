import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.ConjMul
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RIAdd
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RIUi
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RIZero
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RKAdd
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.RKConj

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `stdW_conj_right`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `stdW_conj_right`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma stdW_conj_right (t : ℝ) {u : ℝ} (h : 1 / 3 ≤ u) : stdW u t * ui * star (stdW u t) = sphPt (π * (1 - riseB u)) 0 := by
  have hk : rotKQ (π / 2) = uk := by simp [rotKQ, circ]
  have d : rotIQ (π * t) * uk = uk * rotIQ (-(π * t)) := by ext <;> simp [rotIQ, uk, ui, circ]
  have e : stdW u t = rotKQ (π / 2 + -(π / 2 * riseB u)) * rotIQ (-(2 * π * t)) := by
    rw [stdW, isSmoothStep_riseA.one h, mul_one, hk, ← rK_add, hk]
    calc _ = rotIQ (π * t) * uk * (rotIQ (-(π * t)) * rotIQ (2 * π * t)) * (rotKQ (-(π / 2 * riseB u)) * rotIQ (-(2 * π * t))) := by noncomm_ring
      _ = uk * (rotIQ (-(π * t)) * (rotIQ (-(π * t)) * rotIQ (2 * π * t))) * (rotKQ (-(π / 2 * riseB u)) * rotIQ (-(2 * π * t))) := by rw [d]; noncomm_ring
      _ = _ := by rw [rI_add, rI_add, show -(π * t) + (-(π * t) + 2 * π * t) = 0 by ring, rI_zero]; noncomm_ring
  rw [e, conj_mul, rI_ui, rK_conj]
  congr 1; ring

end QOU.TripleLinking
