import QOU.Transcendental.Nuclear.FiveTwoTransport.ArcXIm

/-!
# `FiveTwoTransport`, step 5 of 11: `arcX_normSq`

Split from `QOU.Transcendental.Nuclear.FiveTwoTransport` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoTransport.lean`.

Archimedean step: T1 arcX_normSq
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem arcX_normSq (φ : ℝ) : (arcX φ).re ^ 2 + (arcX φ).im ^ 2 = 1 := by
  rw [arcX_re, arcX_im]
  nlinarith [Real.sin_sq_add_cos_sq φ]

end QOU.QBeta.FiveTwoDeformedSaddle
