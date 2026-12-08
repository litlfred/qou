import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.NegYpairMemSlitPlaneAll

/-!
# `FiveTwoEnvelopeInstance`, step 52 of 61: `pairDisc_zero_neg`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 pairDisc_zero_neg
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- At `φ = 0` the pair is complex: `β = t − 2 < 0`, and `pairBeta_pos` says that
forces `pairDisc < 0`. Needed because the real-branch statements would otherwise
have to be argued at a point where they are false. -/
theorem pairDisc_zero_neg : pairDisc 0 < 0 := by
  by_contra hcon
  push_neg at hcon
  have hb : 0 < pairBeta 0 := pairBeta_pos (Real.cos_le_one 0) (realRootPath_pos 0)
    (realRootPath_lt_one 0) (unitCubic_realRootPath 0) hcon
  have : pairBeta 0 = realRootPath 0 - 2 := by unfold pairBeta; rw [Real.cos_zero]; ring
  linarith [realRootPath_lt_one 0, this, hb]

end QOU.QBeta.FiveTwoDeformedSaddle
