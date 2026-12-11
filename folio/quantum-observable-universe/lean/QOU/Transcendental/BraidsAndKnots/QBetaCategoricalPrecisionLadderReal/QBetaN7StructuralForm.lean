import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal.QBetaN6StructuralForm

/-!
# `QBetaCategoricalPrecisionLadderReal`, step 11 of 13: `q_beta_n7_structural_form`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaCategoricalPrecisionLadderReal.lean`.

Archimedean step: T3 q_beta_n7_structural_form
-/

namespace QOU.BraidKnot

noncomputable def Q_beta_n7_categorical (q m_e : ℝ) : ℝ :=
  Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q
    * N4_factor q * N5_factor q
    * (1 + qBetaC7Categorical q * (hoefsmitB q) ^ 7 * (hbarQ q) ^ 14)

theorem q_beta_n7_structural_form
    [hC7 : QbetaC7StructuralFormClass]
    (q m_e : ℝ) (_hq : 0 < q) :
    Q_beta_n7_categorical q m_e
      = Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q
        * N4_factor q * N5_factor q
        * (1 + jonesHopfClassicalLimit ^ 3
              * (hoefsmitB q) ^ 7 * (hbarQ q) ^ 14) := by
  unfold Q_beta_n7_categorical
  rw [hC7.c7_is_jones_cubed q _hq]

end QOU.BraidKnot
