import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.NormSqArcX

/-!
# `FiveTwoEnvelopeInstance`, step 14 of 61: `im_arcX_mul`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 im_arcX_mul
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- `Im(x·y) = cos φ·Im y + sin φ·Re y` on the arc. -/
theorem im_arcX_mul (φ : ℝ) (y : ℂ) :
    (arcX φ * y).im = Real.cos φ * y.im + Real.sin φ * y.re := by
  rw [Complex.mul_im, arcX_re, arcX_im]

end QOU.QBeta.FiveTwoDeformedSaddle
