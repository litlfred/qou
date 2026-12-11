import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral.LogOrthoschemeEq

/-!
# `OrthoschemeBaseIntegral`, step 9 of 12: `intervalIntegrable_log_sin_add`

Split from `QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeBaseIntegral.lean`.

Archimedean step: T1 intervalIntegrable_log_sin_add
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

theorem intervalIntegrable_log_sin_add {ψ : ℝ} :
    IntervalIntegrable (fun φ => Real.log (Real.sin (ψ + φ))) volume 0 ψ := by
  have := (intervalIntegrable_log_sin (a := ψ) (b := 2 * ψ)).comp_add_left ψ
  simpa [Function.comp, two_mul] using this

end QOU.Archimedean.HyperbolicVolume
