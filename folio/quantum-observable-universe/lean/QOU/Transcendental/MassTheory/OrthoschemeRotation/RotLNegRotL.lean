import QOU.Transcendental.MassTheory.OrthoschemeRotation.DetRotL

/-!
# `OrthoschemeRotation`, step 3 of 16: `rotL_neg_rotL`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T1 rotL_neg_rotL
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- Rotating by `θ` and then by `−θ` is the identity. -/
theorem rotL_neg_rotL (θ : ℝ) (w : ℝ × ℝ) : rotL (-θ) (rotL θ w) = w := by
  have hpyth := Real.sin_sq_add_cos_sq θ
  simp only [rotL_apply, Real.cos_neg, Real.sin_neg, Prod.ext_iff]
  constructor
  · linear_combination w.1 * hpyth
  · linear_combination w.2 * hpyth

end QOU.Archimedean.HyperbolicVolume
