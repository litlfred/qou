import QOU.Transcendental.MathlibExt.RealizationNormalForm.ExistsNormalForm

/-!
# RealizationNormalForm: `normalForm_unique`

* `normalForm_unique`: the normal form is unique.

Archimedean step: T3 `normalForm_unique`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- The normal form is unique. -/
theorem normalForm_unique {y₁ : K _⦋n⦌} {s₁ : simplex.{u} n} {y₂ : K _⦋m⦌} {s₂ : simplex.{u} m}
    (h₁ : y₁ ∈ K.nonDegenerate n) (i₁ : Interior s₁) (h₂ : y₂ ∈ K.nonDegenerate m)
    (i₂ : Interior s₂) (h : pointOf y₁ s₁ = pointOf y₂ s₂) :
    (⟨n, y₁, s₁⟩ : Σ m : ℕ, (K _⦋m⦌) × simplex.{u} m) = ⟨m, y₂, s₂⟩ := by
  have := congrArg normalForm h
  rw [normalForm_pointOf (isNormalForm_self h₁ i₁), normalForm_pointOf (isNormalForm_self h₂ i₂)]
    at this
  exact congrArg ULift.down this

end SSet
