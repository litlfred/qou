import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.MonodromyRelation

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Local monodromy for any residues, step 9: `H(ε)` is a unit for small `ε`

Archimedean step: T2 exists_isUnit_near_zero
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open Set Complex Finset _root_.KZHolonomy QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.Mass.KZTwoStrandHecke
open KZHolonomy.LocalMonodromy (aSp three_le_norm_aSp aSp_ne_zero norm_inv_aSp_le spec
  spec_ne_zero spec_ne_one formalSol_sym norm_eArc)

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A) (κ : ℂ)
variable [CompleteSpace A]

lemma exists_isUnit_near_zero (hNR : NonResonant (Mc Ω κ 0)) :
    ∃ ε : ℝ, 0 < ε ∧ ε < 1 ∧ IsUnit (cseries (Hc Ω κ hNR) (ε : ℂ)) := by
  have hc := (hasDerivAt_cseries (boundedOn_Hc Ω κ hNR) (z := 0) (by simp)).continuousAt
  obtain ⟨δ, hδ, h⟩ := Metric.continuousAt_iff.1 hc 1 one_pos
  refine ⟨min (δ / 2) (1 / 2), by positivity, by
    have := min_le_right (δ / 2) (1 / 2); linarith, ?_⟩
  have hx := h (x := ((min (δ / 2) (1 / 2) : ℝ) : ℂ)) (by
    rw [dist_zero_right, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
    have := min_le_left (δ / 2) (1 / 2); linarith)
  rw [QOU.KZ.KZHalfMonodromy.cseries_zero, Hc, formalSol_zero, dist_eq_norm, ← norm_neg,
    neg_sub] at hx
  set x := cseries (Hc Ω κ hNR) ((min (δ / 2) (1 / 2) : ℝ) : ℂ)
  have := (Units.oneSub (1 - x) hx).isUnit
  rwa [Units.val_oneSub, sub_sub_cancel] at this

end KZHolonomy.LocalMonodromyOf
