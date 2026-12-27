import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Logic.Equiv.Basic

/-!
# The empty site as the unit object

An empty site is read as the unit object `𝟙_ C` of a braided category. An object `X` beside an empty
site is `X ⊗ 𝟙_ C` or `𝟙_ C ⊗ X`, and a *hop* is a morphism from one to the other.

* `hop_over_eq_under`: crossing the empty site over or under is the same hop.
* `hop_eq_snake`: making a pair at the empty site and removing it with `X` is the same hop.
* `natural_hop`: a family of operators natural in the object takes the same value before and after
  the hop, so no such operator tells which site is empty.
* `hop_unique`: if `X` has only scalar endomorphisms, every hop is a multiple of this one.
* `through_unit_eq_zero`: a morphism that factors through the unit, as a cup-cap bond does, is zero on
  `X` and an empty site when there is no morphism from `X` to the unit.
* `perm_invariant`: a kernel on sites that no relabelling of the sites changes has one value on the
  diagonal and one off it. So without further data every two sites are linked alike.
-/

set_option autoImplicit false

universe v u

namespace EmptySite

open CategoryTheory MonoidalCategory

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

section Braided

variable [BraidedCategory C]

theorem hop_over_eq_under (X : C) : (β_ X (𝟙_ C)).hom = (β_ (𝟙_ C) X).inv := by
  rw [braiding_tensorUnit_right, braiding_inv_tensorUnit_left]

/-- **Pair creation gives the same hop as the braiding.** -/
theorem hop_eq_snake (X Y : C) [ExactPairing X Y] :
    η_ X Y ▷ X ≫ (α_ X Y X).hom ≫ X ◁ ε_ X Y = (β_ (𝟙_ C) X).hom := by
  rw [ExactPairing.evaluation_coevaluation, braiding_tensorUnit_left]

/-- **No natural operator sees the hop.** -/
theorem natural_hop (T : ∀ X : C, X ⟶ X) (hT : ∀ {X Y : C} (f : X ⟶ Y), f ≫ T Y = T X ≫ f) (X : C) :
    (β_ X (𝟙_ C)).hom ≫ T (𝟙_ C ⊗ X) = T (X ⊗ 𝟙_ C) ≫ (β_ X (𝟙_ C)).hom := hT _

/-- **There is one hop up to a scalar.** -/
theorem hop_unique {R : Type*} [CommRing R] [Preadditive C] [Linear R C] (X : C)
    (hX : ∀ f : X ⟶ X, ∃ r : R, f = r • 𝟙 X) (g : X ⊗ 𝟙_ C ⟶ 𝟙_ C ⊗ X) :
    ∃ r : R, g = r • (β_ X (𝟙_ C)).hom := by
  obtain ⟨r, hr⟩ := hX ((ρ_ X).inv ≫ g ≫ (λ_ X).hom)
  refine ⟨r, ?_⟩
  have h : g = (ρ_ X).hom ≫ ((ρ_ X).inv ≫ g ≫ (λ_ X).hom) ≫ (λ_ X).inv := by simp
  rw [h, hr, braiding_tensorUnit_right]
  simp

end Braided

/-- **The cup-cap bond is zero beside an empty site.** -/
theorem through_unit_eq_zero [Limits.HasZeroMorphisms C] (X : C) (hX : ∀ f : X ⟶ 𝟙_ C, f = 0)
    {Y : C} (cap : X ⊗ 𝟙_ C ⟶ 𝟙_ C) (cup : 𝟙_ C ⟶ Y) : cap ≫ cup = 0 := by
  have h : cap = (ρ_ X).hom ≫ (ρ_ X).inv ≫ cap := by simp
  rw [h, hX ((ρ_ X).inv ≫ cap), Limits.comp_zero, Limits.zero_comp]

/-- **Without more data on the sites, every two sites are linked alike.** -/
theorem perm_invariant {S R : Type*} [DecidableEq S] (H : S → S → R)
    (hH : ∀ (s : Equiv.Perm S) (x y : S), H (s x) (s y) = H x y) {x y x' y' : S} (h : x ≠ y)
    (h' : x' ≠ y') : H x y = H x' y' := by
  have e : Equiv.swap x x' x = x' := Equiv.swap_apply_left _ _
  have hy : Equiv.swap x x' y ≠ x' := fun k => h ((Equiv.swap x x').injective (e.trans k.symm))
  rw [← hH (Equiv.swap x x') x y, e, ← hH (Equiv.swap (Equiv.swap x x' y) y') x' (Equiv.swap x x' y),
    Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hy.symm h']

end EmptySite
