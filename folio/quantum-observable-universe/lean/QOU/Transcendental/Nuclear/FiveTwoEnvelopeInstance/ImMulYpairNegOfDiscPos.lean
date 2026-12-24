import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ImDivYpairPosOfDiscPos

/-!
# `FiveTwoEnvelopeInstance`, step 30 of 61: `im_mul_Ypair_neg_of_disc_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 im_mul_Ypair_neg_of_disc_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem im_mul_Ypair_neg_of_disc_pos {φ : ℝ} (h : 0 < pairDisc φ)
    (hsin : 0 < Real.sin φ) :
    (arcX φ * (Ypair φ).1).im < 0 ∧ (arcX φ * (Ypair φ).2).im < 0 := by
  obtain ⟨hp1, hp2, hi1, hi2⟩ := re_Ypair_neg_of_disc_pos h.le
  refine ⟨?_, ?_⟩
  · rw [im_arcX_mul, hi1]
    nlinarith [mul_pos hsin (neg_pos.mpr hp1)]
  · rw [im_arcX_mul, hi2]
    nlinarith [mul_pos hsin (neg_pos.mpr hp2)]

end QOU.QBeta.FiveTwoDeformedSaddle
