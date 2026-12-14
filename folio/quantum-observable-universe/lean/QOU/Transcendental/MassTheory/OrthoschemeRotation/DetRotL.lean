import QOU.Transcendental.MassTheory.OrthoschemeRotation.RotLApply

/-!
# `OrthoschemeRotation`, step 2 of 16: `det_rotL`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T1 det_rotL
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **`det(rot θ) = 1`** — the Pythagorean identity, and the only fact about
rotation that Lebesgue measure cares about. -/
theorem det_rotL (θ : ℝ) : LinearMap.det (rotL θ) = 1 := by
  rw [← LinearMap.det_toMatrix (Module.Basis.finTwoProd ℝ), Matrix.det_fin_two]
  simp [LinearMap.toMatrix_apply, rotL]
  nlinarith [Real.sin_sq_add_cos_sq θ]

end QOU.Archimedean.HyperbolicVolume
