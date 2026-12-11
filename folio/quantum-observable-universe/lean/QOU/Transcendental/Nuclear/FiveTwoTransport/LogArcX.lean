import QOU.Transcendental.Nuclear.FiveTwoTransport.ArcXNormSq

/-!
# `FiveTwoTransport`, step 6 of 11: `log_arcX`

Split from `QOU.Transcendental.Nuclear.FiveTwoTransport` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoTransport.lean`.

Archimedean step: T3 log_arcX
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- `log(e^{iφ}) = iφ` on the principal branch, for `φ ∈ (−π, π]`. -/
theorem log_arcX {φ : ℝ} (hlo : -π < φ) (hhi : φ ≤ π) :
    Complex.log (arcX φ) = (φ : ℂ) * Complex.I := by
  rw [arcX, Complex.log_exp] <;> simpa using ‹_›

end QOU.QBeta.FiveTwoDeformedSaddle
