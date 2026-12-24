import QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic

/-!
# `Qsqrt3SaddleArithmetic`, step 2 of 13: `sin_saddle`

Split from `QOU.Transcendental.Nuclear.Qsqrt3SaddleArithmetic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sin_saddle
-/

namespace QOU.QBeta.Qsqrt3Saddle

open Real

/-- At the saddle `x* = 5/6`, `2·sin(5π/6) = 1` (so `G'(x*) = log 1 = 0`). -/
theorem sin_saddle : 2 * Real.sin (5 * π / 6) = 1 := by
  have h : (5 : ℝ) * π / 6 = π - π / 6 := by ring
  rw [h, Real.sin_pi_sub, Real.sin_pi_div_six]
  norm_num

end QOU.QBeta.Qsqrt3Saddle
