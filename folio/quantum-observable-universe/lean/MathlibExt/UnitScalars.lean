import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# Endomorphisms of the unit object act on all morphisms

In a monoidal category an endomorphism `r` of the unit object acts on every object `X` by
`X ≅ 𝟙 ⊗ X ⟶ 𝟙 ⊗ X ≅ X`. This action is natural in `X`, and it acts on `X ⊗ Y` through `X`; if the
category is braided it also acts through `Y`. In a preadditive monoidal category with additive tensor
product, the morphisms `X ⟶ Y` are therefore a module over the ring `End 𝟙`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

namespace MathlibExt.UnitScalars

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The action of an endomorphism of the unit object on an object. -/
def act (r : End (𝟙_ C)) (X : C) : X ⟶ X := (λ_ X).inv ≫ (r : 𝟙_ C ⟶ 𝟙_ C) ▷ X ≫ (λ_ X).hom

theorem act_naturality (r : End (𝟙_ C)) {X Y : C} (f : X ⟶ Y) : act r X ≫ f = f ≫ act r Y := by
  simp only [act, Category.assoc]
  rw [← leftUnitor_naturality, ← whisker_exchange_assoc, leftUnitor_inv_naturality_assoc]

theorem act_one (X : C) : act (1 : End (𝟙_ C)) X = 𝟙 X := by
  change (λ_ X).inv ≫ (𝟙 (𝟙_ C)) ▷ X ≫ (λ_ X).hom = _
  simp

theorem act_comp (r s : End (𝟙_ C)) (X : C) : act r X ≫ act s X = act (s * r) X := by
  change _ = (λ_ X).inv ≫ ((r : 𝟙_ C ⟶ 𝟙_ C) ≫ (s : 𝟙_ C ⟶ 𝟙_ C)) ▷ X ≫ (λ_ X).hom
  simp [act]

theorem act_tensor_left (r : End (𝟙_ C)) (X Y : C) : act r (X ⊗ Y) = act r X ▷ Y := by
  have h (g : 𝟙_ C ⟶ 𝟙_ C) : (λ_ (X ⊗ Y)).inv ≫ g ▷ (X ⊗ Y) ≫ (λ_ (X ⊗ Y)).hom
      = ((λ_ X).inv ≫ g ▷ X ≫ (λ_ X).hom) ▷ Y := by monoidal
  exact h r

theorem act_tensor_right [BraidedCategory C] (r : End (𝟙_ C)) (X Y : C) :
    act r (X ⊗ Y) = X ◁ act r Y := by
  rw [← cancel_mono (β_ X Y).hom, act_naturality, act_tensor_left,
    BraidedCategory.braiding_naturality_right]

variable [Preadditive C] [MonoidalPreadditive C]

/-- The morphisms `X ⟶ Y` as a module over the endomorphism ring of the unit object. -/
@[reducible] def homModule (X Y : C) : Module (End (𝟙_ C)) (X ⟶ Y) where
  smul r f := act r X ≫ f
  one_smul f := by change act 1 X ≫ f = f; rw [act_one, Category.id_comp]
  mul_smul r s f := by
    change act (r * s) X ≫ f = act r X ≫ act s X ≫ f
    rw [← act_comp, act_naturality s (act r X), Category.assoc]
  smul_zero r := Limits.comp_zero
  smul_add r f g := Preadditive.comp_add _ _ _ _ _ _
  add_smul r s f := by
    change act (r + s) X ≫ f = act r X ≫ f + act s X ≫ f
    have h (g k : 𝟙_ C ⟶ 𝟙_ C) : ((λ_ X).inv ≫ (g + k) ▷ X ≫ (λ_ X).hom) ≫ f
        = ((λ_ X).inv ≫ g ▷ X ≫ (λ_ X).hom) ≫ f + ((λ_ X).inv ≫ k ▷ X ≫ (λ_ X).hom) ≫ f := by
      simp only [MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp, Preadditive.comp_add]
    exact h r s
  zero_smul f := by
    change ((λ_ X).inv ≫ (0 : 𝟙_ C ⟶ 𝟙_ C) ▷ X ≫ (λ_ X).hom) ≫ f = 0
    simp

end MathlibExt.UnitScalars
