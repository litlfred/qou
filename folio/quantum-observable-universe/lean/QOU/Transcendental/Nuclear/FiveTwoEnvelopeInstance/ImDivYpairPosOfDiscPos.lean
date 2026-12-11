import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ReYpairNegOfDiscPos

/-!
# `FiveTwoEnvelopeInstance`, step 29 of 61: `im_div_Ypair_pos_of_disc_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 im_div_Ypair_pos_of_disc_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- The two `Im(y/x)` sign facts on the real branch — proved directly, not
through the conjugacy `Ypair.2 = conj Ypair.1`, which is a complex-branch fact. -/
theorem im_div_Ypair_pos_of_disc_pos {φ : ℝ} (h : 0 < pairDisc φ)
    (hsin : 0 < Real.sin φ) :
    0 < ((Ypair φ).1 / arcX φ).im ∧ 0 < ((Ypair φ).2 / arcX φ).im := by
  obtain ⟨hp1, hp2, hi1, hi2⟩ := re_Ypair_neg_of_disc_pos h.le
  refine ⟨?_, ?_⟩
  · rw [im_arcX_div, hi1]
    nlinarith [mul_pos hsin (neg_pos.mpr hp1)]
  · rw [im_arcX_div, hi2]
    nlinarith [mul_pos hsin (neg_pos.mpr hp2)]

end QOU.QBeta.FiveTwoDeformedSaddle
