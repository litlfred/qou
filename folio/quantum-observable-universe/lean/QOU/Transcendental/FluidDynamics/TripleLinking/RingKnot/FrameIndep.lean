import Mathlib.Analysis.SpecialFunctions.Trigonometric.Angle
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkInvariants
import QOU.Transcendental.FluidDynamics.TripleLinking.StereoInverse
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve

/-!
# Small rings are knots: `frame_indep`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.RingKnot`.

Archimedean step: T2 `frame_indep`

-- Ref: J. Milnor, *Link groups*, §2 (meridians).
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

lemma frame_indep {T N M : E3} (h : det3 T N M ≠ 0) {a b : ℝ} (e : a • N + b • M = 0) : a = 0 ∧ b = 0 := by
  have e1 : a * det3 T N M = det3 T (a • N + b • M) M := by simp [det3]; ring
  have e2 : b * det3 T N M = det3 T N (a • N + b • M) := by simp [det3]; ring
  rw [e] at e1 e2
  exact ⟨(mul_eq_zero.1 (e1.trans (by simp [det3]))).resolve_right h, (mul_eq_zero.1 (e2.trans (by simp [det3]))).resolve_right h⟩

end QOU.TripleLinking
