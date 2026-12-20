import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic.GradSaddleZero
import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic

/-!
# `Qsqrt3SaddleArithmetic`, step 6 of 13: `cot_saddle`

Split from `QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cot_saddle
-/

namespace QOU.QBeta.Qsqrt3Saddle

open Real

/-- `cot(5π/6) = −√3` — the arithmetic that puts the Hessian in `ℚ(√3)`. -/
theorem cot_saddle : Real.cos (5 * π / 6) / Real.sin (5 * π / 6) = -Real.sqrt 3 := by
  rw [cos_saddle, sin_saddle']; ring

end QOU.QBeta.Qsqrt3Saddle
