import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral.MeasureSinEqZero

/-!
# `OrthoschemeBaseIntegral`, step 2 of 12: `ae_sin_ne_zero`

Split from `QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeBaseIntegral.lean`.

Archimedean step: T3 ae_sin_ne_zero
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- Almost every real has `sin t ≠ 0`.  This is what lets `log (2 sin t)` be
split as `log 2 + log (sin t)` under an integral, even though the splitting fails
pointwise exactly where `sin` vanishes. -/
theorem ae_sin_ne_zero : ∀ᵐ t : ℝ, Real.sin t ≠ 0 := by
  rw [MeasureTheory.ae_iff]
  simpa using measure_sin_eq_zero

end QOU.Archimedean.HyperbolicVolume
