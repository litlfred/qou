import QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation.HoefsmitBSqEqTrivWeightDAddStdWeightD
import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal
import QOU.Core.LadderConventionLocalisation

/-!
# `LadderConventionLocalisation`, step 5 of 8: `dWeights_at_one`

Split from `QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 dWeights_at_one
-/

namespace QOU.BraidKnot

/-- The D-weights and coupling at the classical point `q = 1`:
    `y_(2,1)^D = ¼`, `y_(3)^D = ½`, `b² = ¾`. (`c₃`'s value at `q=1`,
    `J_Hopf(1) = −2`, is a **topological input** — the Jones polynomial of the
    Hopf link — NOT derivable from these weights; there is no forced-`c₃` lemma.
    The provable D-structure is the weight/coupling algebra above.) -/
theorem dWeights_at_one :
    stdWeightD (1 : ℝ) = 1 / 4 ∧ trivWeightD (1 : ℝ) = 1 / 2 ∧ hoefsmitB 1 ^ 2 = 3 / 4 := by
  refine ⟨by norm_num [stdWeightD, Ring.inverse_eq_inv'],
    by norm_num [trivWeightD, Ring.inverse_eq_inv'], ?_⟩
  rw [hoefsmitB_sq_eq_one_sub_stdWeightD]; norm_num [stdWeightD, Ring.inverse_eq_inv']
end QOU.BraidKnot
