import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.NotCutYreal

/-!
# `FiveTwoEnvelopeInstance`, step 51 of 61: `neg_Ypair_mem_slitPlane_all`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 neg_Ypair_mem_slitPlane_all
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- `−Ypair ∈ slitPlane` on the whole arc: by `Im ≠ 0` before the collision, by
`Re < 0` at and after it. The two disjuncts, and neither covers both regimes. -/
theorem neg_Ypair_mem_slitPlane_all (φ : ℝ) :
    -(Ypair φ).1 ∈ Complex.slitPlane ∧ -(Ypair φ).2 ∈ Complex.slitPlane := by
  rcases lt_or_ge (pairDisc φ) 0 with h | h
  · exact neg_Ypair_mem_slitPlane h
  · obtain ⟨h1, h2, _, _⟩ := re_Ypair_neg_of_disc_pos h
    exact ⟨Or.inl (by simpa using h1), Or.inl (by simpa using h2)⟩

end QOU.QBeta.FiveTwoDeformedSaddle
