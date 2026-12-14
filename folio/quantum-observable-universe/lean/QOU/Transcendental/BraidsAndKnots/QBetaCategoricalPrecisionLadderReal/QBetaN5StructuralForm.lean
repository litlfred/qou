import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal.QBetaN4StructuralForm

/-!
# `QBetaCategoricalPrecisionLadderReal`, step 9 of 13: `q_beta_n5_structural_form`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaCategoricalPrecisionLadderReal.lean`.

Archimedean step: T3 q_beta_n5_structural_form
-/

namespace QOU.BraidKnot

noncomputable def qBetaC5Categorical (q : ℝ) : ℝ := -(hoefsmitB q) ^ 2 - 1 / 2

class QbetaC5StructuralFormClass : Prop where
  c5_is_kashiwara_offset :
    ∀ (q : ℝ), q > 0 →
      qBetaC5Categorical q = -(hoefsmitB q) ^ 2 - 1 / 2 := by
    intro _q _hq; rfl

noncomputable def Q_beta_n5_categorical (q m_e : ℝ) : ℝ :=
  Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q * N4_factor q
    * (1 + qBetaC5Categorical q * (hoefsmitB q) ^ 5 * (hbarQ q) ^ 10)

theorem q_beta_n5_structural_form
    [hC5 : QbetaC5StructuralFormClass]
    (q m_e : ℝ) (_hq : 0 < q) :
    Q_beta_n5_categorical q m_e
      = Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q * N4_factor q
        * (1 + (-(hoefsmitB q) ^ 2 - 1 / 2)
              * (hoefsmitB q) ^ 5 * (hbarQ q) ^ 10) := by
  unfold Q_beta_n5_categorical
  rw [hC5.c5_is_kashiwara_offset q _hq]

end QOU.BraidKnot
