import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.Tactic.CategoryTheory.Monoidal.PureCoherence

/-!
# Endomorphisms built from a map through the unit are fixed by the braiding

The reading `rem:categorical-neutrality-saturated-shells` asks that the full twist fix a mass endomorphism
`Φ_n` of `A^{⊗ n}` at the saturated levels only. The block does not define `Φ_n`. This file records
what the natural reading gives when `Φ_n` is a tensor power of one endomorphism `f` that factors
through the monoidal unit, as an integral followed by a unit map does: the braiding fixes `f ⊗ f`
on both sides, also with any maps placed to the left and right (`padded_comp_braiding`,
`braiding_comp_padded`). Each braid generator acts on one adjacent pair of factors of `f^{⊗ n}`, so
it fixes `f^{⊗ n}` at every level `n ≥ 2`. The levels `n ≥ 8` play no role.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.UnitFactor

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The braiding of the unit with itself is the identity. -/
theorem braiding_unit_unit : (β_ (𝟙_ C) (𝟙_ C)).hom = 𝟙 (𝟙_ C ⊗ 𝟙_ C) := by
  rw [braiding_tensorUnit_left]
  monoidal

/-- **Two maps through the unit absorb the braiding.** -/
theorem tensor_comp_braiding {X Y : C} (a : X ⟶ 𝟙_ C) (b : 𝟙_ C ⟶ Y) :
    ((a ≫ b) ⊗ₘ (a ≫ b)) ≫ (β_ Y Y).hom = (a ≫ b) ⊗ₘ (a ≫ b) := by
  rw [← tensorHom_comp_tensorHom, Category.assoc, BraidedCategory.braiding_naturality,
    braiding_unit_unit, Category.id_comp]

/-- The same on the other side. -/
theorem braiding_comp_tensor {X Y : C} (a : X ⟶ 𝟙_ C) (b : 𝟙_ C ⟶ Y) :
    (β_ X X).hom ≫ ((a ≫ b) ⊗ₘ (a ≫ b)) = (a ≫ b) ⊗ₘ (a ≫ b) := by
  rw [← BraidedCategory.braiding_naturality, tensor_comp_braiding]

/-- The braiding of one adjacent pair absorbs the pair, whatever stands on either side. -/
theorem padded_comp_braiding {X Y W W' V V' : C} (a : X ⟶ 𝟙_ C) (b : 𝟙_ C ⟶ Y)
    (g : W ⟶ W') (k : V ⟶ V') :
    (g ⊗ₘ (((a ≫ b) ⊗ₘ (a ≫ b)) ⊗ₘ k)) ≫ (𝟙 W' ⊗ₘ ((β_ Y Y).hom ⊗ₘ 𝟙 V'))
      = g ⊗ₘ (((a ≫ b) ⊗ₘ (a ≫ b)) ⊗ₘ k) := by
  rw [tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, tensor_comp_braiding, Category.comp_id,
    Category.comp_id]

/-- The same on the other side. -/
theorem braiding_comp_padded {X Y W W' V V' : C} (a : X ⟶ 𝟙_ C) (b : 𝟙_ C ⟶ Y)
    (g : W ⟶ W') (k : V ⟶ V') :
    (𝟙 W ⊗ₘ ((β_ X X).hom ⊗ₘ 𝟙 V)) ≫ (g ⊗ₘ (((a ≫ b) ⊗ₘ (a ≫ b)) ⊗ₘ k))
      = g ⊗ₘ (((a ≫ b) ⊗ₘ (a ≫ b)) ⊗ₘ k) := by
  rw [tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, braiding_comp_tensor, Category.id_comp,
    Category.id_comp]

end QOU.BraidKnot.UnitFactor
