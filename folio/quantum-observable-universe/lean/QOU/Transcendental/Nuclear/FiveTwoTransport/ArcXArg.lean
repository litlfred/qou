import QOU.Transcendental.Nuclear.FiveTwoTransport.LogArcX

/-!
# `FiveTwoTransport`, step 7 of 11: `arcX_arg`

Split from `QOU.Transcendental.Nuclear.FiveTwoTransport` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoTransport.lean`.

Archimedean step: T3 arcX_arg
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem arcX_arg {φ : ℝ} (hlo : -π < φ) (hhi : φ ≤ π) : (arcX φ).arg = φ := by
  have := congrArg Complex.im (log_arcX hlo hhi)
  simpa [Complex.log_im] using this

end QOU.QBeta.FiveTwoDeformedSaddle
