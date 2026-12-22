import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB
import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB.LogSumBEqNegLog
import QOU.Nuclear.FiveTwoVSide

/-!
# `FiveTwoTransport`, step 1 of 11: `arcX_ne_zero`

Split from `QOU.Transcendental.Nuclear.FiveTwoTransport` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoTransport.lean`.

Archimedean step: T1 arcX_ne_zero
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex Set QOU.MathlibExt

/-! ### 1. The arc -/

/-- The transport path `x(φ) = e^{iφ}`. -/
noncomputable def arcX (φ : ℝ) : ℂ := Complex.exp ((φ : ℂ) * Complex.I)

theorem arcX_ne_zero (φ : ℝ) : arcX φ ≠ 0 := Complex.exp_ne_zero _

end QOU.QBeta.FiveTwoDeformedSaddle
