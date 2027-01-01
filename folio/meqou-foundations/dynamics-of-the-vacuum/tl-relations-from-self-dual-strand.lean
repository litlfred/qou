import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

/-!
# Temperley–Lieb relations from a self-dual strand

A strand `V` with a cap `ev : V ⊗ V ⟶ 𝟙` and a cup `coev : 𝟙 ⟶ V ⊗ V` obeying both
snake identities gives `e := ev ≫ coev` on `V ⊗ V` with
`e ≫ e = ev ≫ δ ≫ coev` (`δ := coev ≫ ev`, the loop value) and the Jones relations
`e₁ e₂ e₁ = e₁`, `e₂ e₁ e₂ = e₂` on `V ⊗ V ⊗ V`. This is the direction
TL(δ) → End(V^{⊗n}) of Temperley–Lieb universality, in any monoidal category.
-/

namespace QOU.DynamicsOfTheVacuum.TLStrand

open CategoryTheory MonoidalCategory

variable {C : Type*} [Category C] [MonoidalCategory C] {V : C}
  (ev : V ⊗ V ⟶ 𝟙_ C) (coev : 𝟙_ C ⟶ V ⊗ V)

/-- The cup-cap element. -/
def e : V ⊗ V ⟶ V ⊗ V := ev ≫ coev

/-- `e ≫ e = ev ≫ δ ≫ coev`: the loop closes to the scalar `δ = coev ≫ ev`. -/
theorem e_sq : e ev coev ≫ e ev coev = ev ≫ (coev ≫ ev) ≫ coev := by
  simp [e, Category.assoc]

/-- `e₁ = e ▷ V` on `(V ⊗ V) ⊗ V`. -/
def e₁ : (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V := e ev coev ▷ V

/-- `e₂ = α ≫ V ◁ e ≫ α⁻¹` on `(V ⊗ V) ⊗ V`. -/
def e₂ : (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V :=
  (α_ V V V).hom ≫ V ◁ e ev coev ≫ (α_ V V V).inv

variable (snake₁ : coev ▷ V ≫ (α_ V V V).hom ≫ V ◁ ev = (λ_ V).hom ≫ (ρ_ V).inv)
  (snake₂ : V ◁ coev ≫ (α_ V V V).inv ≫ ev ▷ V = (ρ_ V).hom ≫ (λ_ V).inv)

include snake₁ snake₂ in
/-- The Jones relation `e₁ e₂ e₁ = e₁`. -/
theorem e₁_e₂_e₁ : e₁ ev coev ≫ e₂ ev coev ≫ e₁ ev coev = e₁ ev coev := by
  have key : coev ▷ V ≫ (α_ V V V).hom ≫ V ◁ ev ≫ V ◁ coev ≫ (α_ V V V).inv ≫ ev ▷ V
      = 𝟙 _ := by
    calc coev ▷ V ≫ (α_ V V V).hom ≫ V ◁ ev ≫ V ◁ coev ≫ (α_ V V V).inv ≫ ev ▷ V
        = (coev ▷ V ≫ (α_ V V V).hom ≫ V ◁ ev) ≫
            (V ◁ coev ≫ (α_ V V V).inv ≫ ev ▷ V) := by simp only [Category.assoc]
      _ = 𝟙 _ := by rw [snake₁, snake₂]; simp
  simp only [e₁, e₂, e, MonoidalCategory.comp_whiskerRight, MonoidalCategory.whiskerLeft_comp,
    Category.assoc]
  calc ev ▷ V ≫ coev ▷ V ≫ (α_ V V V).hom ≫ V ◁ ev ≫ V ◁ coev ≫ (α_ V V V).inv ≫
          ev ▷ V ≫ coev ▷ V
      = ev ▷ V ≫ (coev ▷ V ≫ (α_ V V V).hom ≫ V ◁ ev ≫ V ◁ coev ≫ (α_ V V V).inv ≫
          ev ▷ V) ≫ coev ▷ V := by simp only [Category.assoc]
    _ = ev ▷ V ≫ coev ▷ V := by rw [key, Category.id_comp]

include snake₁ snake₂ in
/-- The Jones relation `e₂ e₁ e₂ = e₂`. -/
theorem e₂_e₁_e₂ : e₂ ev coev ≫ e₁ ev coev ≫ e₂ ev coev = e₂ ev coev := by
  have key : V ◁ coev ≫ (α_ V V V).inv ≫ ev ▷ V ≫ coev ▷ V ≫ (α_ V V V).hom ≫ V ◁ ev
      = 𝟙 _ := by
    calc V ◁ coev ≫ (α_ V V V).inv ≫ ev ▷ V ≫ coev ▷ V ≫ (α_ V V V).hom ≫ V ◁ ev
        = (V ◁ coev ≫ (α_ V V V).inv ≫ ev ▷ V) ≫
            (coev ▷ V ≫ (α_ V V V).hom ≫ V ◁ ev) := by simp only [Category.assoc]
      _ = 𝟙 _ := by rw [snake₁, snake₂]; simp
  simp only [e₁, e₂, e, MonoidalCategory.comp_whiskerRight, MonoidalCategory.whiskerLeft_comp,
    Category.assoc]
  calc (α_ V V V).hom ≫ V ◁ ev ≫ V ◁ coev ≫ (α_ V V V).inv ≫ ev ▷ V ≫ coev ▷ V ≫
          (α_ V V V).hom ≫ V ◁ ev ≫ V ◁ coev ≫ (α_ V V V).inv
      = (α_ V V V).hom ≫ V ◁ ev ≫ (V ◁ coev ≫ (α_ V V V).inv ≫ ev ▷ V ≫ coev ▷ V ≫
          (α_ V V V).hom ≫ V ◁ ev) ≫ V ◁ coev ≫ (α_ V V V).inv := by simp only [Category.assoc]
    _ = (α_ V V V).hom ≫ V ◁ ev ≫ V ◁ coev ≫ (α_ V V V).inv := by
      rw [key, Category.id_comp]

include snake₁ snake₂ in
/-- **The Temperley–Lieb relations of a self-dual strand**, all three together. -/
theorem tl_relations :
    e ev coev ≫ e ev coev = ev ≫ (coev ≫ ev) ≫ coev ∧
      e₁ ev coev ≫ e₂ ev coev ≫ e₁ ev coev = e₁ ev coev ∧
      e₂ ev coev ≫ e₁ ev coev ≫ e₂ ev coev = e₂ ev coev :=
  ⟨e_sq ev coev, e₁_e₂_e₁ ev coev snake₁ snake₂, e₂_e₁_e₂ ev coev snake₁ snake₂⟩

end QOU.DynamicsOfTheVacuum.TLStrand
