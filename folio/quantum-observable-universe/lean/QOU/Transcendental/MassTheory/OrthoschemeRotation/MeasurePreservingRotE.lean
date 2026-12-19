import QOU.Transcendental.MassTheory.OrthoschemeRotation.RotEInjective

/-!
# `OrthoschemeRotation`, step 6 of 16: `measurePreserving_rotE`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T1 measurePreserving_rotE
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **Rotation preserves Lebesgue measure on the plane.**

Via `det = 1`: not via an isometry, because `ℝ × ℝ` does not carry the
Euclidean norm (see the file header). -/
theorem measurePreserving_rotE (θ : ℝ) :
    MeasurePreserving (rotE θ) (volume : Measure (ℝ × ℝ)) (volume : Measure (ℝ × ℝ)) := by
  refine ⟨(rotE θ).measurable, ?_⟩
  have hdet : LinearMap.det (rotL θ) ≠ 0 := by rw [det_rotL]; norm_num
  have h := Measure.map_linearMap_addHaar_eq_smul_addHaar (volume : Measure (ℝ × ℝ)) hdet
  rw [det_rotL] at h
  simp at h
  exact h

end QOU.Archimedean.HyperbolicVolume
