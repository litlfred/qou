import QOU.Transcendental.Nuclear.FiveTwoTransport.HasDerivAtArcX

/-!
# `FiveTwoTransport`, step 3 of 11: `arcX_re`

Split from `QOU.Transcendental.Nuclear.FiveTwoTransport` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoTransport.lean`.

Archimedean step: T1 arcX_re
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem arcX_re (φ : ℝ) : (arcX φ).re = Real.cos φ := by
  simp [arcX, Complex.exp_mul_I, Complex.cos_ofReal_re]

end QOU.QBeta.FiveTwoDeformedSaddle
