import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.BorromeanVolumeIrrationalIff

/-!
# `VolumeIrrationalityStatements`, step 5 of 6: `figureEightVolumeIrrational_iff`

Split from `QOU.Transcendental.MassTheory.VolumeIrrationalityStatements` so that each module carries one archimedean step
(issue #12834). The file's overview is in `VolumeIrrationalityStatements.lean`.

Archimedean step: T1 figureEightVolumeIrrational_iff
-/

namespace QOU.Transcendental.Volumes
open Real

/-- The figure-eight statement is exactly the irrationality of `Cl₂(π/3)`. -/
theorem figureEightVolumeIrrational_iff :
    FigureEightVolumeIrrational ↔ Irrational clausenPiThird := by
  unfold FigureEightVolumeIrrational volFigureEightSeries
  have h := irrational_ratCast_mul_iff (q := (2 : ℚ)) (x := clausenPiThird)
  simpa using h

end QOU.Transcendental.Volumes
