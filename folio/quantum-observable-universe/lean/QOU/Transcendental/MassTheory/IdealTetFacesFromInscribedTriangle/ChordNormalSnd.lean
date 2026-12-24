import QOU.Transcendental.MassTheory.IdealTetFacesFromInscribedTriangle.ChordNormalFst

/-!
# `IdealTetFacesFromInscribedTriangle`, step 2 of 6: `chordNormal_snd`

Split from `QOU.Transcendental.MassTheory.IdealTetFacesFromInscribedTriangle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetFacesFromInscribedTriangle.lean`.

Archimedean step: T1 chordNormal_snd
-/

namespace QOU.Archimedean
open Real RealInnerProductSpace
@[simp] theorem chordNormal_snd (θ : ℝ) : (chordNormal θ).2 = Real.sin θ := rfl

end QOU.Archimedean
