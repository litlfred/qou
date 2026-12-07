import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.ClausenPiThirdSummable

/-!
# `VolumeIrrationalityStatements`, step 4 of 6: `borromeanVolumeIrrational_iff`

Split from `QOU.Transcendental.MassTheory.VolumeIrrationalityStatements` so that each module carries one archimedean step
(issue #12834). The file's overview is in `VolumeIrrationalityStatements.lean`.

Archimedean step: T1 borromeanVolumeIrrational_iff
-/

namespace QOU.Transcendental.Volumes
open Real

/-- **Lean statement** of the Borromean half of `conj:single-volume-irrationality`:
    `8 G` is irrational. -/
def BorromeanVolumeIrrational : Prop := Irrational volBorromeanSeries

/-- **Lean statement** of the figure-eight half: `2 Cl₂(π/3)` is irrational. -/
def FigureEightVolumeIrrational : Prop := Irrational volFigureEightSeries

/-- **Lean statement** of the two-volume part of `conj:borel-zagier-qou-volumes`. -/
def FigureEightBorromeanLinIndep : Prop :=
  LinearIndependent ℚ ![volFigureEightSeries, volBorromeanSeries]

/-- The Borromean statement is exactly the irrationality of Catalan's constant. -/
theorem borromeanVolumeIrrational_iff :
    BorromeanVolumeIrrational ↔ Irrational catalanConstant := by
  unfold BorromeanVolumeIrrational volBorromeanSeries
  have h := irrational_ratCast_mul_iff (q := (8 : ℚ)) (x := catalanConstant)
  simpa using h

end QOU.Transcendental.Volumes
