import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.BraidsAndKnots.QBetaCategoricalPrecisionLadder

/-!
# `QBetaCategoricalPrecisionLadderReal`, step 1 of 13: `hoefsmitB_sq`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaCategoricalPrecisionLadderReal.lean`.

Archimedean step: T1 hoefsmitB_sq
-/

namespace QOU.BraidKnot

/-- Hoefsmit off-diagonal coupling `b = √(q⁴ + q² + 1) / (q² + 1)`. -/
noncomputable def hoefsmitB (q : ℝ) : ℝ :=
  Real.sqrt (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1)

/-- The square of the coupling is the rational `hoefsmitBSq`. -/
theorem hoefsmitB_sq (q : ℝ) : hoefsmitB q ^ 2 = hoefsmitBSq q := by
  unfold hoefsmitB hoefsmitBSq
  rw [div_pow, Real.sq_sqrt (by positivity)]

end QOU.BraidKnot
