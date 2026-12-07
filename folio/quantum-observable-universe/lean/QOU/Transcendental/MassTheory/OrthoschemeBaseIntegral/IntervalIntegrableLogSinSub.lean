import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral.IntervalIntegrableLogSinAdd

/-!
# `OrthoschemeBaseIntegral`, step 10 of 12: `intervalIntegrable_log_sin_sub`

Split from `QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeBaseIntegral.lean`.

Archimedean step: T1 intervalIntegrable_log_sin_sub
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

theorem intervalIntegrable_log_sin_sub {ψ : ℝ} :
    IntervalIntegrable (fun φ => Real.log (Real.sin (ψ - φ))) volume 0 ψ := by
  have := (intervalIntegrable_log_sin (a := ψ) (b := 0)).comp_sub_left ψ
  simpa [Function.comp] using this

end QOU.Archimedean.HyperbolicVolume
