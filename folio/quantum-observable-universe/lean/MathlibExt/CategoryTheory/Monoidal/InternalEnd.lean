import Mathlib.CategoryTheory.Monoidal.Action.Basic
import Mathlib.CategoryTheory.Monoidal.Mon_

/-!
# The internal endomorphism object of an object of a module category is an algebra

Let a monoidal category `C` act on a category `D`, and let `v : D`. An object `A : C` with a
morphism `ev : A ⊙ₗ v ⟶ v` is the *internal endomorphism object* of `v` when every morphism
`X ⊙ₗ v ⟶ v` is `g ⊵ₗ v ≫ ev` for exactly one `g : X ⟶ A`.

* `InternalEnd v A`: the data;
* `InternalEnd.monObj`: `A` is a monoid object, with the multiplication given by acting twice;
* `InternalEnd.mul_ev`, `InternalEnd.one_ev`: the evaluation is an action of `A` on `v`.

-- Ref: [ostrik2003] Module categories, weak Hopf algebras and modular invariants,
-- Transform. Groups 8 (2003) 177-206, https://arxiv.org/abs/math/0111139, §3.2
-/

set_option autoImplicit false

namespace CategoryTheory

open MonoidalCategory MonoidalLeftAction
open scoped MonObj

variable {C D : Type*} [Category C] [Category D] [MonoidalCategory C] [MonoidalLeftAction C D]

/-- `A` is the internal endomorphism object of `v`, with evaluation `ev`. -/
structure InternalEnd (v : D) (A : C) where
  /-- the evaluation -/
  ev : A ⊙ₗ v ⟶ v
  /-- the morphism to `A` that corresponds to `f` -/
  lift : ∀ {X : C}, (X ⊙ₗ v ⟶ v) → (X ⟶ A)
  lift_ev : ∀ {X : C} (f : X ⊙ₗ v ⟶ v), lift f ⊵ₗ v ≫ ev = f
  hom_ext : ∀ {X : C} {f g : X ⟶ A}, f ⊵ₗ v ≫ ev = g ⊵ₗ v ≫ ev → f = g

namespace InternalEnd

variable {v : D} {A : C} (E : InternalEnd v A)

/-- The unit: the identity of `v`. -/
def one : 𝟙_ C ⟶ A := E.lift (λₗ v).hom

/-- The multiplication: act twice. -/
def mul : A ⊗ A ⟶ A := E.lift ((αₗ A A v).hom ≫ A ⊴ₗ E.ev ≫ E.ev)

theorem one_ev : E.one ⊵ₗ v ≫ E.ev = (λₗ v).hom := E.lift_ev _

theorem mul_ev : E.mul ⊵ₗ v ≫ E.ev = (αₗ A A v).hom ≫ A ⊴ₗ E.ev ≫ E.ev := E.lift_ev _

/-- **The internal endomorphism object of `v` is an algebra.** -/
@[reducible]
def monObj : MonObj A where
  one := E.one
  mul := E.mul
  one_mul := E.hom_ext (by
    rw [comp_actionHomLeft, Category.assoc, E.mul_ev, whiskerRight_actionHomLeft]
    simp only [Category.assoc, Iso.inv_hom_id_assoc]
    rw [← action_exchange_assoc, E.one_ev, leftUnitor_actionHom, Category.assoc,
      actionUnitIso_hom_naturality])
  mul_one := E.hom_ext (by
    rw [comp_actionHomLeft, Category.assoc, E.mul_ev, whiskerLeft_actionHomLeft]
    simp only [Category.assoc, Iso.inv_hom_id_assoc]
    rw [← actionHomRight_comp_assoc, E.one_ev, rightUnitor_actionHom, Category.assoc])
  mul_assoc := E.hom_ext (by
    simp only [comp_actionHomLeft, Category.assoc, E.mul_ev, whiskerRight_actionHomLeft,
      whiskerLeft_actionHomLeft, Iso.inv_hom_id_assoc]
    rw [← action_exchange_assoc, E.mul_ev, ← actionHomRight_comp_assoc, E.mul_ev]
    simp only [actionHomRight_comp, Category.assoc]
    simp only [associator_actionHom_assoc, tensor_actionHomRight, Category.assoc,
      Iso.inv_hom_id_assoc])

end InternalEnd

end CategoryTheory
