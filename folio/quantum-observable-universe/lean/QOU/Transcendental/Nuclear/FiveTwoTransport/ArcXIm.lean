import QOU.Transcendental.Nuclear.FiveTwoTransport.ArcXRe

/-!
# `FiveTwoTransport`, step 4 of 11: `arcX_im`

Split from `QOU.Transcendental.Nuclear.FiveTwoTransport` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoTransport.lean`.

Archimedean step: T1 arcX_im
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem arcX_im (φ : ℝ) : (arcX φ).im = Real.sin φ := by
  simp [arcX, Complex.exp_mul_I, Complex.sin_ofReal_re]

end QOU.QBeta.FiveTwoDeformedSaddle
