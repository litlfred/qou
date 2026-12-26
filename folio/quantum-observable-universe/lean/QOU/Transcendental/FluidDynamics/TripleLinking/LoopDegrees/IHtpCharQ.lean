import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.ContinuousCharMap
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.CurvePairCurveX
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.CurvePairCurveY
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees.Defs

/-!
# The degrees of the characteristic map along a continuous loop: `iHtp_charQ`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopDegrees`.

Archimedean step: T2 `iHtp_charQ`

-- Ref: [dgkmsv2009] §2 and Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A homotopy of loops in the complement gives a homotopy of the characteristic maps. -/
lemma iHtp_charQ {X Y : ℝ → S3} (h : CurvePair X Y) {C : ℝ × ℝ → S3} (cC : Continuous C) (pC : ∀ τ s, C (τ, s + 1) = C (τ, s))
    (oC : ∀ q, C q ∈ Off X Y) : IHtp (charQ X Y fun s => C (0, s)) (charQ X Y fun s => C (1, s)) := by
  refine ⟨fun q => qI (charMap (X (q.2 0)) (Y (q.2 1)) (C (q.1, q.2 2))), ?_, fun τ x i => congrArg qI ?_, fun q => ⟨isIm_quatI _, ?_⟩, fun _ => rfl, fun _ => rfl⟩
  · refine qI.continuous.comp (continuous_charMap (h.curveX.cont.comp (by fun_prop)) (h.curveY.cont.comp (by fun_prop)) (cC.comp (by fun_prop))
      (fun _ => h.disj _ _) (fun _ => (oC _).2 _) fun _ => ((oC _).1 _).symm)
  · fin_cases i <;> simp [h.perX, h.perY, pC]
  · rw [norm_qI]; exact nrm_unitV (confF_ne (h.disj _ _).symm ((oC _).1 _).symm ((oC _).2 _))

end QOU.TripleLinking
