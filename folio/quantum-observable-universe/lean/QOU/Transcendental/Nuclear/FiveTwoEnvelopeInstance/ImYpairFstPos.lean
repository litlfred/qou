import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.PairImPos

/-!
# `FiveTwoEnvelopeInstance`, step 12 of 61: `im_Ypair_fst_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 im_Ypair_fst_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem im_Ypair_fst_pos {φ : ℝ} (h : pairDisc φ < 0) : 0 < ((Ypair φ).1).im := by
  rw [Ypair_of_disc_neg h]
  simpa using pairIm_pos h

end QOU.QBeta.FiveTwoDeformedSaddle
