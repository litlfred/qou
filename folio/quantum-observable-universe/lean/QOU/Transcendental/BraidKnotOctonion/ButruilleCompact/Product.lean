import QOU.Transcendental.BraidKnotOctonion.ButruilleCompact.SpecialUnitary
import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3

/-!
# The model `S³ × S³` is compact

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleCompact`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.compactSpace_modelS3S3`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

/-- **The model `S³ × S³` is compact.** -/
theorem compactSpace_modelS3S3 {t : ℝ} (ht : 3 * t ^ 2 = 1) :
    CompactSpace (modelS3S3 ht).X.M := by
  haveI := compactSpace_SU 2
  change CompactSpace (SU 2 × SU 2)
  infer_instance

end QOU.Eightfold.ButruilleNK.SU2
