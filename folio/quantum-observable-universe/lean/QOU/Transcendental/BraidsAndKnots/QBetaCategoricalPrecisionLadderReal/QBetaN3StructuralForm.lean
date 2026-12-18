import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal.PrecisionLadderN5CanonicalCompat

/-!
# `QBetaCategoricalPrecisionLadderReal`, step 7 of 13: `q_beta_n3_structural_form`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaCategoricalPrecisionLadderReal.lean`.

Archimedean step: T3 q_beta_n3_structural_form
-/

namespace QOU.BraidKnot

-- Ref: [leitner2026] rem:q-beta-categorical-precision-ladder
noncomputable def Q_beta_n3_categorical (q m_e : ℝ) : ℝ :=
  Q_beta_form_A q m_e * N1_factor q * N2_factor q
    * (1 + qBetaC3Categorical q * (hoefsmitB q) ^ 3 * (hbarQ q) ^ 6)

-- Ref: [leitner2026] rem:q-beta-categorical-precision-ladder
-- Ref: [jones1985] doi:10.1090/S0273-0979-1985-15304-2
theorem q_beta_n3_structural_form
    [hC3 : QbetaC3StructuralFormClass]
    (q m_e : ℝ) (_hq : 0 < q) :
    Q_beta_n3_categorical q m_e
      = Q_beta_form_A q m_e * N1_factor q * N2_factor q
        * (1 + jonesHopfClassicalLimit * (hoefsmitB q) ^ 3 * (hbarQ q) ^ 6) := by
  unfold Q_beta_n3_categorical
  rw [hC3.c3_is_jones_hopf q _hq]

end QOU.BraidKnot
