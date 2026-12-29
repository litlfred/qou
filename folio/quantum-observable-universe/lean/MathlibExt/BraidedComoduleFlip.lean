import Mathlib.CategoryTheory.Monoidal.Hopf_

/-!
# From right to left comodules of a Hopf object

Let `A` be a Hopf object of a braided monoidal category, and `ρ : X ⟶ X ⊗ A` a right coaction. The braiding
followed by the antipode gives a left coaction `X ⟶ X ⊗ A ⟶ A ⊗ X ⟶ A ⊗ X` (`flipCoaction_coassoc`,
`flipCoaction_counit`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MonObj ComonObj HopfObj BraidedCategory

namespace MathlibExt.BraidedComodule

universe v u
variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] {A : C} [HopfObj A] {X : C}

/-- The left coaction of a right coaction. -/
def flipCoaction (ρ : X ⟶ X ⊗ A) : X ⟶ A ⊗ X := ρ ≫ (β_ X A).hom ≫ 𝒮[A] ▷ X

theorem flipCoaction_counit (ρ : X ⟶ X ⊗ A) (h : ρ ≫ X ◁ ε[A] = (ρ_ X).inv) :
    flipCoaction ρ ≫ ε[A] ▷ X ≫ (λ_ X).hom = 𝟙 X := by
  rw [flipCoaction, Category.assoc, Category.assoc, ← comp_whiskerRight_assoc, antipode_counit,
    ← braiding_naturality_right_assoc, reassoc_of% h, braiding_tensorUnit_right]
  simp

theorem flipCoaction_coassoc (ρ : X ⟶ X ⊗ A) (h : ρ ≫ ρ ▷ A ≫ (α_ X A A).hom = ρ ≫ X ◁ Δ[A]) :
    flipCoaction ρ ≫ A ◁ flipCoaction ρ = flipCoaction ρ ≫ Δ[A] ▷ X ≫ (α_ A A X).hom := by
  have h1 : ρ ≫ (β_ X A).hom ≫ (𝒮[A] ≫ Δ[A]) ▷ X ≫ (α_ A A X).hom =
      ρ ≫ ρ ▷ A ≫ (α_ X A A).hom ≫ (β_ X (A ⊗ A)).hom ≫ ((β_ A A).hom ≫ (𝒮[A] ⊗ₘ 𝒮[A])) ▷ X ≫
        (α_ A A X).hom := by
    rw [antipode_comul, reassoc_of% h, comp_whiskerRight, Category.assoc, braiding_naturality_right_assoc]
  have h2 : (β_ (X ⊗ A) A).hom ≫ A ◁ (β_ X A).hom = (α_ X A A).hom ≫ (β_ X (A ⊗ A)).hom ≫
      (β_ A A).hom ▷ X ≫ (α_ A A X).hom := by
    rw [braiding_tensor_left_hom, braiding_tensor_right_hom]
    have h := yang_baxter X A A
    rw [Iso.inv_comp_eq] at h
    simp only [Category.assoc, Iso.hom_inv_id_assoc, h]
  have h3 : (𝒮[A] ⊗ₘ 𝒮[A]) ▷ X ≫ (α_ A A X).hom =
      (α_ A A X).hom ≫ 𝒮[A] ▷ (A ⊗ X) ≫ A ◁ 𝒮[A] ▷ X := by
    rw [tensorHom_def, comp_whiskerRight, Category.assoc, associator_naturality_middle,
      associator_naturality_left_assoc]
  calc _ = ρ ≫ ((β_ X A).hom ≫ A ◁ ρ) ≫ 𝒮[A] ▷ (X ⊗ A) ≫ A ◁ (β_ X A).hom ≫ A ◁ 𝒮[A] ▷ X := by
        simp only [flipCoaction, whiskerLeft_comp, Category.assoc, whisker_exchange_assoc]
    _ = ρ ≫ ρ ▷ A ≫ ((β_ (X ⊗ A) A).hom ≫ A ◁ (β_ X A).hom) ≫ 𝒮[A] ▷ (A ⊗ X) ≫ A ◁ 𝒮[A] ▷ X := by
        rw [← braiding_naturality_left]; simp only [Category.assoc, whisker_exchange_assoc]
    _ = ρ ≫ (β_ X A).hom ≫ (𝒮[A] ≫ Δ[A]) ▷ X ≫ (α_ A A X).hom := by
        rw [h1, h2, comp_whiskerRight]; simp only [Category.assoc, h3]
    _ = _ := by simp only [flipCoaction, comp_whiskerRight, Category.assoc]

end MathlibExt.BraidedComodule
