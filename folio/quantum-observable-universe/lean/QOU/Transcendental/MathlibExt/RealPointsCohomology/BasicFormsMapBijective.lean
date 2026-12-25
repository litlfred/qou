import QOU.Transcendental.MathlibExt.RealPointsCohomology.MapBasicFormsMap

/-!
# Basic forms and the cohomology of discrete groups in a product of general linear groups, step 2 of 3: `basicFormsMap_bijective`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsCohomology`.

Archimedean step: T3 `GeneralLinear.basicFormsMap_bijective`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares SmoothForms SquareIntegrableForms

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]
  {Γ Γ' : Type} [Group Γ] [Group Γ']
  (f : Γ →* (RealPoints 𝕜 κ)ˣ) (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : RealPoints 𝕜 κ)‖ ≤ R}.Finite)
  (f' : Γ' →* (RealPoints 𝕜 κ)ˣ)
  (hf' : ∀ R : ℝ, {γ : Γ' | ‖(f' γ : RealPoints 𝕜 κ)‖ ≤ R}.Finite)
  {α : Γ' →* Γ} {g : (RealPoints 𝕜 κ)ˣ}

variable {F : Type} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F] {q : ℕ}

theorem basicFormsMap_bijective (h : FormsComparison F f q) :
    Function.Bijective (basicFormsMap (F := F) f hf q) :=
  trivialMap_basic_bijective f hf _ h

end MathlibExt.GeneralLinear
