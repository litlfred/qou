import QOU.Transcendental.MathlibExt.BorelBlochWigner.ExistsBorelRegulatorEq

/-!
# Borel's regulator on K₃ is the Bloch–Wigner function, step 6 of 8: `blochWignerRegulator_bijective`

The overview is in `QOU.Transcendental.MathlibExt.BorelBlochWigner`.

Archimedean step: T3 `IsNumberOrder.blochWignerRegulator_bijective`
-/

set_option autoImplicit false

namespace IsNumberOrder

open MathlibExt MathlibExt.GeneralLinear MathlibExt.BorelRegulator MathlibExt.HermitianSquares
  NumberField KTheory TensorProduct Module QOU.Archimedean

/-- **The values of the Bloch–Wigner function at the complex places are an isomorphism** `K₃^ind(K) ⊗ ℝ ≃ ℝ^{r₂}`. -/
theorem blochWignerRegulator_bijective (K : Type) [Field K] [NumberField K] [DecidableEq K] :
    Function.Bijective ((blochWignerRegulator K).liftBaseChange ℝ) := by
  have h := borelRankTheorem_fraction (𝓞 K) K
  obtain ⟨h5, h6⟩ := h.2 2 le_rfl
  have : Subsingleton (RationalK K 2) := h.1 1 le_rfl
  have : Module.Finite ℚ (RationalK K 3) := h5
  obtain ⟨h₁, h₂⟩ := finrank_rationalKInd_three K
  refine ⟨(LinearMap.injective_iff_surjective_of_finrank_eq_finrank ?_).2 (blochWignerRegulator_surjective K),
    blochWignerRegulator_surjective K⟩
  let _ := Fintype.ofFinite {w : InfinitePlace K // w.IsComplex}
  rw [finrank_baseChange, h₂.trans h6, finrank_fintype_fun_eq_card, (ComplexHoms.counts_eq_places _ inferInstance).2]
  have h (α : Type) (i j : Fintype α) : @Fintype.card α i = @Fintype.card α j := by
    rw [Subsingleton.elim i j]
  exact h _ _ _

end IsNumberOrder
