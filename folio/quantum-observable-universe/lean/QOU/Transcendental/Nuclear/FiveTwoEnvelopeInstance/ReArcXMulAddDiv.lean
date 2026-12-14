import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ImArcXDiv

/-!
# `FiveTwoEnvelopeInstance`, step 16 of 61: `re_arcX_mul_add_div`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 re_arcX_mul_add_div
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **The identity regime 3 runs on**: `Re(x·y) + Re(y/x) = 2cos φ·Re y`. No sign
of an imaginary part appears in it, which is the point — regime 3 is where
neither `Im` argument is available. -/
theorem re_arcX_mul_add_div (φ : ℝ) (y : ℂ) :
    (arcX φ * y).re + (y / arcX φ).re = 2 * Real.cos φ * y.re := by
  rw [Complex.mul_re, Complex.div_re, normSq_arcX, arcX_re, arcX_im]; ring

end QOU.QBeta.FiveTwoDeformedSaddle
