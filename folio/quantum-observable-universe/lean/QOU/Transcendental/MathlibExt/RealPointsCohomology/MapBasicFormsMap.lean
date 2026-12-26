import QOU.Transcendental.MathlibExt.BasicMapNaturality
import QOU.Transcendental.MathlibExt.GeneralLinearCohomology

/-!
# Basic forms and the cohomology of discrete groups in a product of general linear groups, step 1 of 3: `map_basicFormsMap`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsCohomology`.

Archimedean step: T3 `GeneralLinear.map_basicFormsMap`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares SmoothForms SquareIntegrableForms

section Forms

variable {ι : Type} [Fintype ι] (𝕜 : ι → Type) [∀ i, RCLike (𝕜 i)] (κ : Type) [Fintype κ]
  (F : Type) [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The basic alternating forms for a product of general linear groups. -/
noncomputable abbrev basicForms (q : ℕ) := basicInvariants (RealPoints 𝕜 κ) F q

end Forms

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]
  {Γ Γ' : Type} [Group Γ] [Group Γ']
  (f : Γ →* (RealPoints 𝕜 κ)ˣ) (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : RealPoints 𝕜 κ)‖ ≤ R}.Finite)
  (f' : Γ' →* (RealPoints 𝕜 κ)ˣ)
  (hf' : ∀ R : ℝ, {γ : Γ' | ‖(f' γ : RealPoints 𝕜 κ)‖ ≤ R}.Finite)
  {α : Γ' →* Γ} {g : (RealPoints 𝕜 κ)ˣ}

section Classes

variable {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

/-- The classes of the basic alternating forms in the cohomology of a discrete group. -/
noncomputable def basicFormsMap (q : ℕ) :
    basicForms 𝕜 κ F q →ₗ[ℝ] groupCohomology (Rep.trivial ℝ Γ F) (q + 1) :=
  trivialMap f hf (starConvex_squares_pi fun i => starConvex_squares (𝕜 i) κ) (q + 1) ∘ₗ
    (basicInvariants (RealPoints 𝕜 κ) F q).subtype

theorem map_basicFormsMap (h : ∀ γ, g * f (α γ) = f' γ * g) (q : ℕ) (β : basicForms 𝕜 κ F q) :
    groupCohomology.restrict ℝ α F (q + 1) (basicFormsMap f hf q β) = basicFormsMap f' hf' q β :=
  map_trivialMap f hf f' hf' _ h (q + 1) β.1

end Classes

end MathlibExt.GeneralLinear
