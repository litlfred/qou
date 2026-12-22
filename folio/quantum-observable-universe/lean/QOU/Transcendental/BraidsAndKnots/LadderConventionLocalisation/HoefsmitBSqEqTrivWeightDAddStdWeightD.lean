import QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation.HoefsmitBSqEqOneSubStdWeightD
import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal
import QOU.Core.LadderConventionLocalisation

/-!
# `LadderConventionLocalisation`, step 4 of 8: `hoefsmitB_sq_eq_trivWeightD_add_stdWeightD`

Split from `QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 hoefsmitB_sq_eq_trivWeightD_add_stdWeightD
-/

namespace QOU.BraidKnot

/-- **`b² = y_(3)^D + y_(2,1)^D`** — complementary form of
    `hoefsmitB_sq_eq_one_sub_stdWeightD`. -/
theorem hoefsmitB_sq_eq_trivWeightD_add_stdWeightD (q : ℝ) :
    hoefsmitB q ^ 2 = trivWeightD q + stdWeightD q := by
  rw [hoefsmitB_sq_eq_one_sub_stdWeightD, trivWeightD_eq q (isUnit_iff_ne_zero.mpr (by positivity))]
  ring
end QOU.BraidKnot
