import QOU.Transcendental.MathlibExt.RealizationNormalForm.ExistsFace

/-!
# RealizationNormalForm: `face_unique`

* `face_unique`: the face with a given point in its interior is unique.

Archimedean step: T3 `face_unique`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- The face with a given point in its interior is unique. -/
theorem face_unique {m₁ m₂ : ℕ} (θ₁ : ⦋m₁⦌ ⟶ ⦋n⦌) (θ₂ : ⦋m₂⦌ ⟶ ⦋n⦌) (s₁ : simplex.{u} m₁)
    (s₂ : simplex.{u} m₂) (h₁ : Function.Injective θ₁.toOrderHom)
    (h₂ : Function.Injective θ₂.toOrderHom) (i₁ : Interior s₁) (i₂ : Interior s₂)
    (h : push θ₁ s₁ = push θ₂ s₂) : ∃ e : m₁ = m₂, by subst e; exact θ₁ = θ₂ ∧ s₁ = s₂ := by
  have r (i : Fin (n + 1)) : (∃ j : Fin (m₁ + 1), θ₁.toOrderHom j = i) ↔
      ∃ j : Fin (m₂ + 1), θ₂.toOrderHom j = i := by
    have a := push_ne_zero_iff θ₁ s₁ i
    have b := push_ne_zero_iff θ₂ s₂ i
    rw [h] at a
    constructor
    · rintro ⟨j, hj⟩
      obtain ⟨j', hj', _⟩ := b.mp (a.mpr ⟨j, hj, i₁ j⟩)
      exact ⟨j', hj'⟩
    · rintro ⟨j, hj⟩
      obtain ⟨j', hj', _⟩ := a.mp (b.mpr ⟨j, hj, i₂ j⟩)
      exact ⟨j', hj'⟩
  let f₁ : Fin (m₁ + 1) → Fin (n + 1) := θ₁.toOrderHom
  let f₂ : Fin (m₂ + 1) → Fin (n + 1) := θ₂.toOrderHom
  have im : Finset.univ.image f₁ = Finset.univ.image f₂ := by
    ext i; simpa [f₁, f₂] using r i
  have c₁ : (Finset.univ.image f₁).card = m₁ + 1 := by
    rw [Finset.card_image_of_injective _ h₁, Finset.card_univ]; exact Fintype.card_fin _
  have c₂ : (Finset.univ.image f₁).card = m₂ + 1 := by
    rw [im, Finset.card_image_of_injective _ h₂, Finset.card_univ]; exact Fintype.card_fin _
  obtain rfl : m₁ = m₂ := by omega
  refine ⟨rfl, ?_⟩
  have e₁ := Finset.orderEmbOfFin_unique c₁ (f := f₁) (fun x => Finset.mem_image_of_mem _
    (Finset.mem_univ x)) (θ₁.toOrderHom.monotone.strictMono_of_injective h₁)
  have e₂ := Finset.orderEmbOfFin_unique c₁ (f := f₂) (fun x => im ▸ Finset.mem_image_of_mem _
    (Finset.mem_univ x)) (θ₂.toOrderHom.monotone.strictMono_of_injective h₂)
  have e : θ₁ = θ₂ := SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _ (e₁.trans e₂.symm))
  subst e
  refine ⟨rfl, hom_ext_coord fun j => ?_⟩
  rw [← push_mono_apply θ₁ h₁ s₁, ← push_mono_apply θ₁ h₁ s₂, h]

end SSet
