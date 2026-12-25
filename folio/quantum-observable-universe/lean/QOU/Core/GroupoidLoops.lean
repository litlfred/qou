import Mathlib.CategoryTheory.Endomorphism
import Mathlib.CategoryTheory.Groupoid
import Mathlib.Tactic.Group

/-!
# QOU.Core.GroupoidLoops — loops at one object from arrows of a groupoid

Choose an arrow `r x : b ⟶ x` for each object of a groupoid. Then each arrow `g : x ⟶ y` gives a loop at
`b`, written `loop r g`, and composition of arrows becomes the product of loops (`loop_comp`). A
multiplicative function on all arrows gives a homomorphism on the automorphism group of `b` (`homOf`).

In `Aut b` the product `f * g` is `g` followed by `f`, so inverses are taken in both definitions.
-/

set_option autoImplicit false

namespace QOU.Core.GroupoidLoops

open CategoryTheory

universe v u

variable {C : Type u} [Groupoid.{v} C] {b : C}

/-- **The loop at `b` of an arrow**, inverted. -/
def loop (r : ∀ x, b ⟶ x) {x y : C} (g : x ⟶ y) : Aut b :=
  .of { hom := r y ≫ Groupoid.inv g ≫ Groupoid.inv (r x)
        inv := r x ≫ g ≫ Groupoid.inv (r y)
        hom_inv_id := by simp
        inv_hom_id := by simp }

theorem loop_comp (r : ∀ x, b ⟶ x) {x y z : C} (g : x ⟶ y) (h : y ⟶ z) :
    loop r (g ≫ h) = loop r g * loop r h := by
  ext1
  apply Iso.ext
  change _ = (r z ≫ Groupoid.inv h ≫ Groupoid.inv (r y)) ≫ r y ≫ Groupoid.inv g ≫ Groupoid.inv (r x)
  simp [loop]

/-- Every automorphism of `b` is a loop. -/
theorem loop_inv (r : ∀ x, b ⟶ x) (hr : r b = 𝟙 b) (f : Aut b) : loop r f.asIso.inv = f := by
  ext1
  apply Iso.ext
  change r b ≫ Groupoid.inv f.asIso.inv ≫ Groupoid.inv (r b) = f.asIso.hom
  rw [hr]
  simp [Groupoid.inv_eq_inv]

variable {Γ : Type*} [Group Γ]

/-- **The homomorphism of a multiplicative function on arrows.** -/
def homOf (τ : ∀ {x y : C}, (x ⟶ y) → Γ) (hτ : ∀ {x y z : C} (g : x ⟶ y) (h : y ⟶ z),
    τ (g ≫ h) = τ g * τ h) (b : C) : Aut b →* Γ :=
  MonoidHom.mk' (fun f => (τ f.asIso.hom)⁻¹) fun f g => by
    change (τ (g.asIso.hom ≫ f.asIso.hom))⁻¹ = _
    rw [hτ, mul_inv_rev]

theorem homOf_loop (τ : ∀ {x y : C}, (x ⟶ y) → Γ) (hτ : ∀ {x y z : C} (g : x ⟶ y) (h : y ⟶ z),
    τ (g ≫ h) = τ g * τ h) (r : ∀ x, b ⟶ x) {x y : C} (g : x ⟶ y) :
    homOf τ hτ b (loop r g) = τ (r x) * τ g * (τ (r y))⁻¹ := by
  have h1 : ∀ x : C, τ (𝟙 x) = 1 := fun x => mul_eq_left.1 ((hτ (𝟙 x) (𝟙 x)).symm.trans
    (congrArg τ (Category.comp_id _)))
  have hi : ∀ {x y : C} (g : x ⟶ y), τ (Groupoid.inv g) = (τ g)⁻¹ := fun g =>
    eq_inv_of_mul_eq_one_left ((hτ _ _).symm.trans ((congrArg τ (Groupoid.inv_comp g)).trans (h1 _)))
  change (τ (r y ≫ Groupoid.inv g ≫ Groupoid.inv (r x)))⁻¹ = _
  rw [hτ, hτ, hi, hi]
  group

end QOU.Core.GroupoidLoops
