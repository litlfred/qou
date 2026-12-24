import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ImYpairFstPos

/-!
# `FiveTwoEnvelopeInstance`, step 13 of 61: `normSq_arcX`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 normSq_arcX
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem normSq_arcX (φ : ℝ) : Complex.normSq (arcX φ) = 1 := by
  have h := arcX_normSq φ
  simp only [Complex.normSq_apply]
  nlinarith [h]

end QOU.QBeta.FiveTwoDeformedSaddle
