import Mathlib.CategoryTheory.Linear.Basic

/-!
# Retracts of an object with only scalar endomorphisms

`C` is a category linear over a commutative ring `R`. Let `X` be an object whose endomorphisms are the scalars `r • 𝟙`, each
by one `r` only, and let `R` have no idempotents but `0` and `1`.

* `retract_eq`: if `A` is a retract of `X` and is not zero, then `A` is isomorphic to `X`.
* `not_both`: so two objects that are not zero and not isomorphic are not both retracts of `X`.

If `R` has another idempotent `e`, then `e` splits objects, and the statement fails.
-/

set_option autoImplicit false

namespace MathlibExt.ScalarRetract

open CategoryTheory

universe v u w

variable {C : Type u} [Category.{v} C] [Preadditive C] {R : Type w} [CommRing R] [Linear R C]

/-- **A retract that is not zero is the whole object.** -/
theorem retract_eq (hR : ∀ r : R, r * r = r → r = 0 ∨ r = 1) {X A : C} (hX : ∀ f : X ⟶ X, ∃ r : R, f = r • 𝟙 X)
    (hX' : ∀ r s : R, r • 𝟙 X = s • 𝟙 X → r = s) (i : A ⟶ X) (p : X ⟶ A) (h : i ≫ p = 𝟙 A) (hA : 𝟙 A ≠ 0) :
    p ≫ i = 𝟙 X := by
  obtain ⟨r, hr⟩ := hX (p ≫ i)
  have h1 : (p ≫ i) ≫ (p ≫ i) = p ≫ i := by rw [Category.assoc, ← Category.assoc i, h, Category.id_comp]
  have h2 : r * r = r := hX' _ _ (by
    rw [hr, Linear.smul_comp, Linear.comp_smul, Category.comp_id, smul_smul] at h1
    exact h1)
  rcases hR r h2 with rfl | rfl
  · exfalso
    refine hA ?_
    rw [zero_smul] at hr
    rw [← h, ← Category.id_comp p, ← Category.assoc, ← Category.comp_id (i ≫ 𝟙 X)]
    have : i ≫ p = (i ≫ p) ≫ (i ≫ p) := by rw [h, Category.comp_id]
    rw [Category.comp_id, Category.comp_id, this, Category.assoc, ← Category.assoc p, hr, Limits.zero_comp, Limits.comp_zero]
  · rw [hr, one_smul]

/-- **Two objects that are not zero and not isomorphic are not both retracts of `X`.** -/
theorem not_both (hR : ∀ r : R, r * r = r → r = 0 ∨ r = 1) {X A B : C} (hX : ∀ f : X ⟶ X, ∃ r : R, f = r • 𝟙 X)
    (hX' : ∀ r s : R, r • 𝟙 X = s • 𝟙 X → r = s) (i : A ⟶ X) (p : X ⟶ A) (h : i ≫ p = 𝟙 A) (hA : 𝟙 A ≠ 0)
    (i' : B ⟶ X) (p' : X ⟶ B) (h' : i' ≫ p' = 𝟙 B) (hB : 𝟙 B ≠ 0) : Nonempty (A ≅ B) := by
  have e : A ≅ X := ⟨i, p, h, retract_eq hR hX hX' i p h hA⟩
  have e' : B ≅ X := ⟨i', p', h', retract_eq hR hX hX' i' p' h' hB⟩
  exact ⟨e ≪≫ e'.symm⟩

end MathlibExt.ScalarRetract
