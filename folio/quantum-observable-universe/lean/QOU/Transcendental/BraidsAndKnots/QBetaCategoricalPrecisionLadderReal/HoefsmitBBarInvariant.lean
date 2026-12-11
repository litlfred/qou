import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal.QBetaCategoricalEqAlg

/-!
# `QBetaCategoricalPrecisionLadderReal`, step 3 of 13: `hoefsmitB_bar_invariant`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaCategoricalPrecisionLadderReal.lean`.

Archimedean step: T3 hoefsmitB_bar_invariant
-/

namespace QOU.BraidKnot

-- Ref: [leitner2026] rem:q-beta-categorical-precision-ladder
-- Ref: [jones1985] doi:10.2307/1971403
-- Ref: [wenzl1988] doi:10.1007/BF01239526
theorem hoefsmitB_bar_invariant (q : ℝ) (_hq : 0 < q) :
    hoefsmitB q⁻¹ = hoefsmitB q := by
  have _hq' : q ≠ 0 := ne_of_gt _hq
  unfold hoefsmitB
  have e1 : q⁻¹ ^ 4 + q⁻¹ ^ 2 + 1 = (q ^ 4 + q ^ 2 + 1) / (q ^ 2) ^ 2 := by
    field_simp; ring
  have e2 : q⁻¹ ^ 2 + 1 = (q ^ 2 + 1) / q ^ 2 := by field_simp; ring
  rw [e1, e2, Real.sqrt_div (by positivity), Real.sqrt_sq (sq_nonneg q)]
  field_simp

end QOU.BraidKnot
