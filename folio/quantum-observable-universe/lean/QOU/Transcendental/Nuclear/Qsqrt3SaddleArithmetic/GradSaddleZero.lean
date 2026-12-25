import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic.CosSaddle
import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic

/-!
# `Qsqrt3SaddleArithmetic`, step 5 of 13: `grad_saddle_zero`

Split from `QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 grad_saddle_zero
-/

namespace QOU.QBeta.Qsqrt3Saddle

open Real

/-- **Critical point:** `G'(x*) = log(2 sin(5π/6)) = 0`. -/
theorem grad_saddle_zero : Real.log (2 * Real.sin (5 * π / 6)) = 0 := by
  rw [sin_saddle, Real.log_one]

end QOU.QBeta.Qsqrt3Saddle
