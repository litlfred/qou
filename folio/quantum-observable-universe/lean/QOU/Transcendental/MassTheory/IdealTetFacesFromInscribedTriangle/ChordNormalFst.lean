import QOU.Transcendental.MassTheory.HyperbolicDihedralAngle

/-!
# `IdealTetFacesFromInscribedTriangle`, step 1 of 6: `chordNormal_fst`

Split from `QOU.Transcendental.MassTheory.IdealTetFacesFromInscribedTriangle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetFacesFromInscribedTriangle.lean`.

Archimedean step: T1 chordNormal_fst
-/

namespace QOU.Archimedean

open Real RealInnerProductSpace

/-- The **outward base normal** of the chord half-plane at central direction `θ`:
the unit vector `(cos θ, sin θ)`.  (Matches `chordHalfplane _ θ _`'s functional
`w·(cos θ, sin θ)`.) -/
noncomputable def chordNormal (θ : ℝ) : ℝ × ℝ := (Real.cos θ, Real.sin θ)

@[simp] theorem chordNormal_fst (θ : ℝ) : (chordNormal θ).1 = Real.cos θ := rfl

end QOU.Archimedean
