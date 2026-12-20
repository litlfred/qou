import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity.CbrtTwoCube
import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity

/-!
# `DLadderRadiusAlgebraicity`, step 6 of 11: `cbrt_two_sq`

Split from `QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cbrt_two_sq
-/

namespace QOU.QBeta.DLadderRadiusAlgebraicity

open Real

theorem cbrt_two_sq : ((2:ℝ) ^ ((1:ℝ) / 3)) ^ 2 = (2:ℝ) ^ ((2:ℝ) / 3) := by
  rw [← Real.rpow_natCast ((2:ℝ) ^ ((1:ℝ) / 3)) 2, ← Real.rpow_mul (by norm_num)]
  norm_num

end QOU.QBeta.DLadderRadiusAlgebraicity
