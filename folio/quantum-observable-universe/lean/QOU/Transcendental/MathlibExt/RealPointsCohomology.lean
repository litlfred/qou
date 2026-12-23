import QOU.Transcendental.MathlibExt.RealPointsCohomology.BasicFormsMapBijective

/-!
# Basic forms and the cohomology of discrete groups in a product of general linear groups

This is the comparison of the basic alternating forms with group cohomology for a product of the
algebras of operators on `𝕜ᵢⁿ`, with `𝕜ᵢ` the real or the complex numbers.

* `GeneralLinear.basicForms`: the basic alternating forms.
* `GeneralLinear.basicFormsMap`: their classes in the cohomology of a discrete group.
* `GeneralLinear.map_basicFormsMap`: the classes are natural in the group.
* `GeneralLinear.basicFormsMap_bijective`, `GeneralLinear.restrict_bijective`: the consequences of
  the comparison theorem.

Archimedean step: T3 `GeneralLinear.restrict_bijective`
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

include hf hf' in
theorem restrict_bijective (h : ∀ γ, g * f (α γ) = f' γ * g) (h₁ : FormsComparison F f q)
    (h₂ : FormsComparison F f' q) :
    Function.Bijective (groupCohomology.restrict ℝ α F (q + 1)) :=
  map_bijective f hf f' hf' (starConvex_squares_pi fun i => starConvex_squares (𝕜 i) κ) h h₁ h₂

end MathlibExt.GeneralLinear
