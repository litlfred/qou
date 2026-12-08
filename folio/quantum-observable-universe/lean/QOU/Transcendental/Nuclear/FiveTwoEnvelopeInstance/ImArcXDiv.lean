import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ImArcXMul

/-!
# `FiveTwoEnvelopeInstance`, step 15 of 61: `im_arcX_div`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 im_arcX_div
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- `Im(y/x) = cos φ·Im y − sin φ·Re y` on the arc — the *other* combination, and
the reason the two branches are not related by flipping one sign. -/
theorem im_arcX_div (φ : ℝ) (y : ℂ) :
    (y / arcX φ).im = Real.cos φ * y.im - Real.sin φ * y.re := by
  rw [Complex.div_im, normSq_arcX, arcX_re, arcX_im]; ring

end QOU.QBeta.FiveTwoDeformedSaddle
