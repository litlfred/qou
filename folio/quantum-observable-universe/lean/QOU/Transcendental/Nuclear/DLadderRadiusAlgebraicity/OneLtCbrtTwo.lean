import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity.UtildeAtFold
import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity

/-!
# `DLadderRadiusAlgebraicity`, step 4 of 11: `one_lt_cbrt_two`

Split from `QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 one_lt_cbrt_two
-/

namespace QOU.QBeta.DLadderRadiusAlgebraicity

open Real

/-- `1 < 2^{1/3}`. -/
theorem one_lt_cbrt_two : (1:ℝ) < (2:ℝ) ^ ((1:ℝ) / 3) := by
  have := Real.one_lt_rpow_iff_of_pos (x := (2:ℝ)) two_pos (y := (1:ℝ)/3)
  rw [this]
  norm_num

end QOU.QBeta.DLadderRadiusAlgebraicity
