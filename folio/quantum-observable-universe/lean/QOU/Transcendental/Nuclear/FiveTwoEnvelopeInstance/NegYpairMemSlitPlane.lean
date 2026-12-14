import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.PairImNeZero

/-!
# `FiveTwoEnvelopeInstance`, step 8 of 61: `neg_Ypair_mem_slitPlane`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 neg_Ypair_mem_slitPlane
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem neg_Ypair_mem_slitPlane {φ : ℝ} (h : pairDisc φ < 0) :
    -(Ypair φ).1 ∈ Complex.slitPlane ∧ -(Ypair φ).2 ∈ Complex.slitPlane := by
  obtain ⟨h1, h2⟩ := pair_im_ne_zero h
  exact ⟨Or.inr (by simpa using h1), Or.inr (by simpa using h2)⟩

end QOU.QBeta.FiveTwoDeformedSaddle
