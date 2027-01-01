import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic

/-!
# The dual of a finite sum

In a monoidal category with a bilinear tensor product, the sum of the duals is a dual of a finite sum
(`biproductExactPairing`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Limits

namespace MathlibExt

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

section Slide

variable {X D Y E P Q A : C} [ExactPairing X D] [ExactPairing Y E]

theorem slide_left (a : X ⟶ P) (b : D ⟶ Q) (p : A ⟶ E) (c : P ⟶ Y) :
    A ◁ (η_ X D ≫ (a ⊗ₘ b)) ≫ (α_ A P Q).inv ≫ ((p ⊗ₘ c) ≫ ε_ Y E) ▷ Q =
      p ▷ 𝟙_ C ≫ E ◁ η_ X D ≫ (α_ E X D).inv ≫ (E ◁ (a ≫ c)) ▷ D ≫ ε_ Y E ▷ D ≫ 𝟙_ C ◁ b := by
  have h1 : (p ⊗ₘ c) ≫ ε_ Y E = p ▷ P ≫ E ◁ c ≫ ε_ Y E := by rw [MonoidalCategory.tensorHom_def, Category.assoc]
  rw [h1, MonoidalCategory.tensorHom_def, MonoidalCategory.whiskerLeft_comp, MonoidalCategory.whiskerLeft_comp,
    Category.assoc, Category.assoc, associator_inv_naturality_right_assoc, whisker_exchange,
    associator_inv_naturality_middle_assoc, ← comp_whiskerRight_assoc, whisker_exchange_assoc, comp_whiskerRight_assoc,
    ← associator_inv_naturality_left_assoc, whisker_exchange_assoc]
  simp only [comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc]

theorem slide_right (a : X ⟶ P) (b : D ⟶ Q) (p : A ⟶ Y) (c : Q ⟶ E) :
    (η_ X D ≫ (a ⊗ₘ b)) ▷ A ≫ (α_ P Q A).hom ≫ P ◁ ((c ⊗ₘ p) ≫ ε_ Y E) =
      𝟙_ C ◁ p ≫ η_ X D ▷ Y ≫ (α_ X D Y).hom ≫ X ◁ ((b ≫ c) ▷ Y) ≫ X ◁ ε_ Y E ≫ a ▷ 𝟙_ C := by
  have h1 : (c ⊗ₘ p) ≫ ε_ Y E = Q ◁ p ≫ c ▷ Y ≫ ε_ Y E := by rw [MonoidalCategory.tensorHom_def', Category.assoc]
  rw [h1, MonoidalCategory.tensorHom_def', comp_whiskerRight, comp_whiskerRight, Category.assoc, Category.assoc,
    associator_naturality_left_assoc, ← whisker_exchange, associator_naturality_middle_assoc,
    ← MonoidalCategory.whiskerLeft_comp_assoc, ← whisker_exchange_assoc, MonoidalCategory.whiskerLeft_comp_assoc,
    ← associator_naturality_right_assoc, ← whisker_exchange_assoc]
  simp only [comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc]

end Slide

variable [Preadditive C] [MonoidalPreadditive C]
variable {ι : Type} [Fintype ι] (X D : ι → C) [HasBiproduct X] [HasBiproduct D]

/-- **The sum of the duals is a dual of the sum.** -/
@[reducible] noncomputable def biproductExactPairing [∀ i, ExactPairing (X i) (D i)] : ExactPairing (⨁ X) (⨁ D) where
  coevaluation' := ∑ i, η_ (X i) (D i) ≫ (biproduct.ι X i ⊗ₘ biproduct.ι D i)
  evaluation' := ∑ i, (biproduct.π D i ⊗ₘ biproduct.π X i) ≫ ε_ (X i) (D i)
  coevaluation_evaluation' := by
    classical
    rw [whiskerLeft_sum, sum_whiskerRight, Preadditive.sum_comp]
    simp only [Preadditive.comp_sum, slide_left]
    have h : ∀ i, ∑ j, (biproduct.π D j ▷ 𝟙_ C ≫ D j ◁ η_ (X i) (D i) ≫ (α_ (D j) (X i) (D i)).inv ≫
        (D j ◁ (biproduct.ι X i ≫ biproduct.π X j)) ▷ D i ≫ ε_ (X j) (D j) ▷ D i ≫ 𝟙_ C ◁ biproduct.ι D i) =
          (ρ_ _).hom ≫ (biproduct.π D i ≫ biproduct.ι D i) ≫ (λ_ _).inv := fun i => by
      rw [Finset.sum_eq_single i (fun j _ hj => by rw [biproduct.ι_π_ne _ (Ne.symm hj)]; simp)
        fun h => absurd (Finset.mem_univ i) h, biproduct.ι_π_self, MonoidalCategory.whiskerLeft_id, id_whiskerRight,
        Category.id_comp, ExactPairing.coevaluation_evaluation_assoc]
      simp
    rw [Finset.sum_congr rfl fun i _ => h i, ← Preadditive.comp_sum, ← Preadditive.sum_comp, biproduct.total,
      Category.id_comp]
  evaluation_coevaluation' := by
    classical
    rw [sum_whiskerRight, whiskerLeft_sum, Preadditive.sum_comp]
    simp only [Preadditive.comp_sum, slide_right]
    have h : ∀ i, ∑ j, (𝟙_ C ◁ biproduct.π X j ≫ η_ (X i) (D i) ▷ X j ≫ (α_ (X i) (D i) (X j)).hom ≫
        X i ◁ ((biproduct.ι D i ≫ biproduct.π D j) ▷ X j) ≫ X i ◁ ε_ (X j) (D j) ≫ biproduct.ι X i ▷ 𝟙_ C) =
          (λ_ _).hom ≫ (biproduct.π X i ≫ biproduct.ι X i) ≫ (ρ_ _).inv := fun i => by
      rw [Finset.sum_eq_single i (fun j _ hj => by rw [biproduct.ι_π_ne _ (Ne.symm hj)]; simp)
        fun h => absurd (Finset.mem_univ i) h, biproduct.ι_π_self, id_whiskerRight, MonoidalCategory.whiskerLeft_id,
        Category.id_comp, ExactPairing.evaluation_coevaluation_assoc]
      simp
    rw [Finset.sum_congr rfl fun i _ => h i, ← Preadditive.comp_sum, ← Preadditive.sum_comp, biproduct.total,
      Category.id_comp]

end MathlibExt
