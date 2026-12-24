import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal.HoefsmitBBarInvariant

/-!
# `QBetaCategoricalPrecisionLadderReal`, step 4 of 13: `q_beta_categorical_precision_ladder`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaCategoricalPrecisionLadderReal.lean`.

Archimedean step: T3 q_beta_categorical_precision_ladder
-/

namespace QOU.BraidKnot

-- Ref: [leitner2026] rem:q-beta-categorical-precision-ladder
-- Ref: [jones1985] doi:10.1090/S0273-0979-1985-15304-2
theorem q_beta_categorical_precision_ladder (q m_e : ℝ) (_hq : 0 < q) :
    Q_beta_categorical q m_e
      = Q_beta_form_A q m_e
        * Real.cos (alpha q - hoefsmitB q * (hbarQ q) ^ 2 / 2)
        * (1 - (hoefsmitB q) ^ 2 * (hbarQ q) ^ 4)
        * (1 + jonesHopfClassicalLimit * (hoefsmitB q) ^ 3 * (hbarQ q) ^ 6)
        * (1 + jonesHopfClassicalLimit
              * (hoefsmitB q) ^ 4 * (hoefsmitB q) ^ 4 * (hbarQ q) ^ 8)
        * (1 + (-(hoefsmitB q) ^ 2 - 1 / 2)
              * (hoefsmitB q) ^ 5 * (hbarQ q) ^ 10) := by
  unfold Q_beta_categorical N1_factor N2_factor N3_factor N4_factor N5_factor
  ring

end QOU.BraidKnot
