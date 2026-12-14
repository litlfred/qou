import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal.QBetaN5StructuralForm

/-!
# `QBetaCategoricalPrecisionLadderReal`, step 10 of 13: `q_beta_n6_structural_form`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaCategoricalPrecisionLadderReal.lean`.

Archimedean step: T3 q_beta_n6_structural_form
-/

namespace QOU.BraidKnot

noncomputable def qBetaC6Categorical (q : ℝ) : ℝ := jonesHopfClassicalLimit ^ 2 * (hoefsmitB q) ^ 2

class QbetaC6StructuralFormClass : Prop where
  c6_is_jones_sq_kashiwara :
    ∀ (q : ℝ), q > 0 →
      qBetaC6Categorical q = jonesHopfClassicalLimit ^ 2 * (hoefsmitB q) ^ 2 := by
    intro _q _hq; rfl

noncomputable def Q_beta_n6_categorical (q m_e : ℝ) : ℝ :=
  Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q
    * N4_factor q * N5_factor q
    * (1 + qBetaC6Categorical q * (hoefsmitB q) ^ 6 * (hbarQ q) ^ 12)

theorem q_beta_n6_structural_form
    [hC6 : QbetaC6StructuralFormClass]
    (q m_e : ℝ) (_hq : 0 < q) :
    Q_beta_n6_categorical q m_e
      = Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q
        * N4_factor q * N5_factor q
        * (1 + jonesHopfClassicalLimit ^ 2 * (hoefsmitB q) ^ 2
              * (hoefsmitB q) ^ 6 * (hbarQ q) ^ 12) := by
  unfold Q_beta_n6_categorical
  rw [hC6.c6_is_jones_sq_kashiwara q _hq]

end QOU.BraidKnot
