import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic.SinSaddle
import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic

/-!
# `Qsqrt3SaddleArithmetic`, step 3 of 13: `sin_saddle'`

Split from `QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sin_saddle'
-/

namespace QOU.QBeta.Qsqrt3Saddle

open Real

/-- `sin(5π/6) = 1/2`. -/
theorem sin_saddle' : Real.sin (5 * π / 6) = 1 / 2 := by
  have := sin_saddle; linarith

end QOU.QBeta.Qsqrt3Saddle
