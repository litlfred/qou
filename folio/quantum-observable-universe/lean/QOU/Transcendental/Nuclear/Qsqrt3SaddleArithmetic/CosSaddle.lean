import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic.SinSaddlePrime
import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic

/-!
# `Qsqrt3SaddleArithmetic`, step 4 of 13: `cos_saddle`

Split from `QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_saddle
-/

namespace QOU.QBeta.Qsqrt3Saddle

open Real

/-- `cos(5π/6) = −√3/2`. -/
theorem cos_saddle : Real.cos (5 * π / 6) = -(Real.sqrt 3 / 2) := by
  have h : (5 : ℝ) * π / 6 = π - π / 6 := by ring
  rw [h, Real.cos_pi_sub, Real.cos_pi_div_six]

end QOU.QBeta.Qsqrt3Saddle
