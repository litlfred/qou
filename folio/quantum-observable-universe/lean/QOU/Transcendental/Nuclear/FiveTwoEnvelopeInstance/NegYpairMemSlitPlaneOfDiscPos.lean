import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.HasDerivAtEnvelopeSConcrete

/-!
# `FiveTwoEnvelopeInstance`, step 36 of 61: `neg_Ypair_mem_slitPlane_of_disc_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 neg_Ypair_mem_slitPlane_of_disc_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- On the real branch `−y` is a **positive real**, so it is in `slitPlane` by
`Re > 0` rather than by `Im ≠ 0` — the opposite disjunct from the complex case. -/
theorem neg_Ypair_mem_slitPlane_of_disc_pos {φ : ℝ} (h : 0 < pairDisc φ) :
    -(Ypair φ).1 ∈ Complex.slitPlane ∧ -(Ypair φ).2 ∈ Complex.slitPlane := by
  obtain ⟨hp1, hp2, _, _⟩ := re_Ypair_neg_of_disc_pos h.le
  exact ⟨Or.inl (by simpa using hp1), Or.inl (by simpa using hp2)⟩

end QOU.QBeta.FiveTwoDeformedSaddle
