import Mathlib.Tactic

/-!
# Binding-energy error amplification

Binding is a mass defect `B = M_free − M_atom` with `B ≪ M_atom`. A relative
error `δ` in the predicted bound-state mass is amplified by the factor
`M_atom / B` in the predicted binding energy. For light nuclei this factor is
of order 10²–10³, so a sub-percent error in the bound-state mass (the
step-9a per-knot mass-prediction error) becomes a tens-of-percent error in
the binding energy (the step-9b gap). The two are one error, not two.

This is a pure error-propagation identity over `ℝ` — no q-deformation, no
calibration input, no fit. It quantifies why per-knot mass accuracy gates
binding accuracy.

-- Ref: [leitner2026] prop:binding-error-amplification
-/

namespace QOU.MassTheory.BindingErrorAmplification

/-- The amplification factor: bound-state mass over binding energy. -/
noncomputable def amplification (M_atom B : ℝ) : ℝ := M_atom / B

/-- **Binding-energy error amplification.**  With binding defined as the mass
    defect `B = M_free − M_atom`, and the predicted bound mass carrying
    relative error `δ` (`M_atom_pred = M_atom·(1 + δ)`, exact `M_free`), the
    predicted binding `B_pred = M_free − M_atom_pred` has relative error

      `(B_pred − B) / B = −δ · (M_atom / B)`.

    The amplification factor is the mass-to-binding ratio `M_atom / B`. -/
theorem binding_rel_error
    (M_free M_atom B δ : ℝ)
    (hB : B = M_free - M_atom) :
    (M_free - M_atom * (1 + δ) - B) / B = -δ * (M_atom / B) := by
  rw [hB]; ring

/-- The amplification factor exceeds `k` exactly when `k` bindings fit strictly inside the
bound-state mass. -/
theorem lt_amplification_iff {M_atom B k : ℝ} (hB : 0 < B) :
    k < amplification M_atom B ↔ k * B < M_atom :=
  lt_div_iff₀ hB

end QOU.MassTheory.BindingErrorAmplification
