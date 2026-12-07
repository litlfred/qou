import QOU.Transcendental.MassTheory.IdealTetFacesFromInscribedTriangle.ChordNormalSnd

/-!
# `IdealTetFacesFromInscribedTriangle`, step 3 of 6: `chordNormal_unit`

Split from `QOU.Transcendental.MassTheory.IdealTetFacesFromInscribedTriangle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetFacesFromInscribedTriangle.lean`.

Archimedean step: T1 chordNormal_unit
-/

namespace QOU.Archimedean
open Real RealInnerProductSpace

theorem chordNormal_unit (θ : ℝ) : (chordNormal θ).1 ^ 2 + (chordNormal θ).2 ^ 2 = 1 := by
  simp [Real.cos_sq_add_sin_sq]

end QOU.Archimedean
