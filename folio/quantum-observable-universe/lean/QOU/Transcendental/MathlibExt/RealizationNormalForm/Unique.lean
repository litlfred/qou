import QOU.Transcendental.MathlibExt.RealizationNormalForm.ExistsIsNormalForm

/-!
# RealizationNormalForm: `IsNormalForm.unique`

* `IsNormalForm.unique`

Archimedean step: T3 `IsNormalForm.unique`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

theorem IsNormalForm.unique {m₁ m₂ : ℕ} {x : K _⦋n⦌} {t : simplex.{u} n} {y₁ : K _⦋m₁⦌}
    {s₁ : simplex.{u} m₁} {y₂ : K _⦋m₂⦌} {s₂ : simplex.{u} m₂} (h₁ : IsNormalForm x t y₁ s₁)
    (h₂ : IsNormalForm x t y₂ s₂) :
    (⟨m₁, y₁, s₁⟩ : Σ m : ℕ, (K _⦋m⦌) × simplex.{u} m) = ⟨m₂, y₂, s₂⟩ := by
  obtain ⟨d₁, l₁, θ₁, r₁, σ₁, a₁, b₁, c₁, e₁, f₁, rfl⟩ := h₁
  obtain ⟨d₂, l₂, θ₂, r₂, σ₂, a₂, b₂, c₂, e₂, f₂, rfl⟩ := h₂
  obtain ⟨rfl, rfl, rfl⟩ := face_unique θ₁ θ₂ r₁ r₂ a₁ a₂ b₁ b₂ (c₁.trans c₂.symm)
  obtain rfl := K.unique_nonDegenerate_dim _ σ₁ ⟨y₁, d₁⟩ f₁ σ₂ ⟨y₂, d₂⟩ f₂
  obtain rfl := congrArg Subtype.val
    (K.unique_nonDegenerate_simplex _ σ₁ ⟨y₁, d₁⟩ f₁ σ₂ ⟨y₂, d₂⟩ f₂)
  obtain rfl := K.unique_nonDegenerate_map _ σ₁ ⟨y₁, d₁⟩ f₁ σ₂ ⟨y₁, d₂⟩ f₂
  rfl

end SSet
