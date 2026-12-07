import QOU.Transcendental.MassTheory.FiveTwoInnerMirror.UseqStepContract

/-!
# `FiveTwoInnerMirror`, step 7 of 9: `Useq_zero`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerMirror` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerMirror.lean`.

Archimedean step: T1 Useq_zero
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- The mirror half starts from the single value `F(ζ)`. -/
theorem Useq_zero (N : ℕ) : Useq N 0 = innerF N (zetaN N) := by
  simp [Useq, sProd]

end QOU.Knot.FiveTwoHorn
