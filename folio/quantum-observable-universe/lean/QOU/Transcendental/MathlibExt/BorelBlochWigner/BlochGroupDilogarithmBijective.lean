import QOU.Transcendental.MathlibExt.BorelBlochWigner.BlochWignerRegulatorBijective

/-!
# Borel's regulator on K₃ is the Bloch–Wigner function, step 7 of 8: `blochGroup_dilogarithm_bijective`

The overview is in `QOU.Transcendental.MathlibExt.BorelBlochWigner`.

Archimedean step: T3 `IsNumberOrder.blochGroup_dilogarithm_bijective`
-/

set_option autoImplicit false

namespace IsNumberOrder

open MathlibExt MathlibExt.GeneralLinear MathlibExt.BorelRegulator NumberField KTheory TensorProduct Module StableBloch

variable (K : Type) [Field K] [NumberField K] [DecidableEq K]

/-- **On the Bloch group**: the values of the Bloch–Wigner function at the complex places are an isomorphism
`B(K) ⊗ ℝ ≃ ℝ^{r₂}`. -/
theorem blochGroup_dilogarithm_bijective : Function.Bijective
    ((LinearMap.pi fun w : {w : InfinitePlace K // w.IsComplex} =>
      dilogRat (complexEmbedding K w) ∘ₗ SuslinTheorem.inclBloch K).liftBaseChange ℝ) := by
  have h := blochWignerRegulator_bijective K
  let e := (SuslinTheorem.suslinEquiv K).baseChange ℚ ℝ _ _
  have he : ((LinearMap.pi fun w : {w : InfinitePlace K // w.IsComplex} =>
      dilogRat (complexEmbedding K w) ∘ₗ SuslinTheorem.inclBloch K).liftBaseChange ℝ) ∘ₗ e.toLinearMap =
        (blochWignerRegulator K).liftBaseChange ℝ := by
    refine LinearMap.restrictScalars_injective ℚ (TensorProduct.ext' fun r y => ?_)
    change ((LinearMap.pi fun w : {w : InfinitePlace K // w.IsComplex} =>
      dilogRat (complexEmbedding K w) ∘ₗ SuslinTheorem.inclBloch K).liftBaseChange ℝ) (r ⊗ₜ SuslinTheorem.suslinEquiv K y) =
        (blochWignerRegulator K).liftBaseChange ℝ (r ⊗ₜ y)
    rw [LinearMap.liftBaseChange_tmul, LinearMap.liftBaseChange_tmul]
    refine congrArg (r • ·) (funext fun w => ?_)
    exact congrArg (dilogRat (complexEmbedding K w)) (SuslinTheorem.inclBloch_suslinEquiv y)
  rw [← he] at h
  exact (Function.Bijective.of_comp_iff _ e.bijective).1 h

end IsNumberOrder
