import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal.QBetaN3StructuralForm

/-!
# `QBetaCategoricalPrecisionLadderReal`, step 8 of 13: `q_beta_n4_structural_form`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaCategoricalPrecisionLadderReal.lean`.

Archimedean step: T3 q_beta_n4_structural_form
-/

namespace QOU.BraidKnot

-- Ref: [leitner2026] rem:q-beta-categorical-precision-ladder
noncomputable def qBetaC4Categorical (q : ℝ) : ℝ := jonesHopfClassicalLimit * (hoefsmitB q) ^ 4

-- Ref: [leitner2026] rem:q-beta-categorical-precision-ladder
-- Ref: [jones1985] doi:10.1090/S0273-0979-1985-15304-2
class QbetaC4StructuralFormClass : Prop where
  c4_is_jones_kashiwara :
    ∀ (q : ℝ), q > 0 →
      qBetaC4Categorical q = jonesHopfClassicalLimit * (hoefsmitB q) ^ 4 := by
    intro _q _hq; rfl

/-- **The `N = 4` class holds by definition (bean `qou-ew5q`).** `qBetaC4Categorical` is defined
to be `J · b⁴`, so the field is `rfl`. The content is that definition, an input of the ladder. -/
instance : QbetaC4StructuralFormClass := {}

noncomputable def Q_beta_n4_categorical (q m_e : ℝ) : ℝ :=
  Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q
    * (1 + qBetaC4Categorical q * (hoefsmitB q) ^ 4 * (hbarQ q) ^ 8)

theorem q_beta_n4_structural_form
    [hC4 : QbetaC4StructuralFormClass]
    (q m_e : ℝ) (_hq : 0 < q) :
    Q_beta_n4_categorical q m_e
      = Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q
        * (1 + jonesHopfClassicalLimit * (hoefsmitB q) ^ 4
              * (hoefsmitB q) ^ 4 * (hbarQ q) ^ 8) := by
  unfold Q_beta_n4_categorical
  rw [hC4.c4_is_jones_kashiwara q _hq]

end QOU.BraidKnot
