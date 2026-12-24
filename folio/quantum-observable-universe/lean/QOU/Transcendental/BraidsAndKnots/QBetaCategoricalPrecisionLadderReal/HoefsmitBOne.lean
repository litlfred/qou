import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal.QBetaN7StructuralForm

/-!
# `QBetaCategoricalPrecisionLadderReal`, step 12 of 13: `hoefsmitB_one`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaCategoricalPrecisionLadderReal.lean`.

Archimedean step: T3 hoefsmitB_one
-/

namespace QOU.BraidKnot

/-- Hoefsmit coupling at the classical point: `b(1) = √3/2`. -/
theorem hoefsmitB_one : hoefsmitB 1 = Real.sqrt 3 / 2 := by
  unfold hoefsmitB
  rw [show (1 : ℝ) ^ 4 + 1 ^ 2 + 1 = 3 by norm_num,
      show (1 : ℝ) ^ 2 + 1 = 2 by norm_num]

end QOU.BraidKnot
