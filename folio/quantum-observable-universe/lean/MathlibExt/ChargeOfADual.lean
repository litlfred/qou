import MathlibExt.ForceSector
import Mathlib.CategoryTheory.Preadditive.Biproducts
import Mathlib.CategoryTheory.Monoidal.Preadditive

/-!
# What a dual says about charges

`L` is an object whose full turn around another object `A` is a scalar, the charge of `A` as `L` sees it.

* `turn_dual`: the dual of `A` has the inverse charge.
* `eq_zero_of_charge`: there is no nonzero map from the unit object to an object of charge `a`, if `a - 1` is a unit.
* `exists_partner`: if the sum of the `T j` is a dual of the sum of the `S i`, then for every `i` with `S i` not zero there
  is a `j` with a nonzero map from the unit object to `S i ⊗ T j`.
* `exists_opposite_charge`: so a `T j` has the opposite charge of `S i`.
-/

set_option autoImplicit false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre Limits

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

section Partner

variable [Preadditive C] [MonoidalPreadditive C] {ι κ : Type} [Finite κ] {S : ι → C} {T : κ → C}
  [HasBiproduct S] [HasBiproduct T]

/-- **Every summand of an object has a partner in the dual.** -/
theorem exists_partner [ExactPairing (⨁ S) (⨁ T)] (i : ι) (hi : 𝟙 (S i) ≠ 0) :
    ∃ (j : κ) (h : 𝟙_ C ⟶ S i ⊗ T j), h ≠ 0 := by
  by_contra H
  push Not at H
  have := Fintype.ofFinite κ
  have h1 : η_ (⨁ S) (⨁ T) ≫ biproduct.π S i ▷ (⨁ T) = 0 := by
    rw [← Category.comp_id (η_ (⨁ S) (⨁ T) ≫ _), ← MonoidalCategory.whiskerLeft_id, ← biproduct.total,
      whiskerLeft_sum, Preadditive.comp_sum]
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [MonoidalCategory.whiskerLeft_comp, ← Category.assoc,
      H j ((η_ (⨁ S) (⨁ T) ≫ biproduct.π S i ▷ (⨁ T)) ≫ S i ◁ biproduct.π T j), zero_comp]
  have h2 : biproduct.π S i = (λ_ _).inv ≫ (η_ (⨁ S) (⨁ T) ≫ biproduct.π S i ▷ (⨁ T)) ▷ (⨁ S) ≫ (α_ _ _ _).hom ≫
      S i ◁ ε_ (⨁ S) (⨁ T) ≫ (ρ_ _).hom := by
    rw [comp_whiskerRight, Category.assoc, associator_naturality_left_assoc, ← whisker_exchange_assoc,
      rightUnitor_naturality, ExactPairing.evaluation_coevaluation_assoc, Iso.inv_hom_id_assoc, Iso.inv_hom_id_assoc]
  refine hi ?_
  rw [← biproduct.ι_π_self S i, h2, h1]
  simp

end Partner

variable [BraidedCategory C] [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C] {L : C}

/-- **The dual has the inverse charge.** -/
theorem turn_dual {A D : C} [ExactPairing A D] {a : Rˣ} (h : doubleBraiding L A = (a : R) • 𝟙 _) :
    doubleBraiding L D = ((a⁻¹ : Rˣ) : R) • 𝟙 _ := by
  have t : doubleBraiding L (D ⊗ A) = (a : R) • ((α_ L D A).inv ≫ doubleBraiding L D ▷ A ≫ (α_ L D A).hom) := by
    rw [doubleBraiding_tensor, h]
    simp [doubleBraiding, MonoidalLinear.whiskerLeft_smul]
  have n := doubleBraiding_natural (𝟙 L) (ε_ A D)
  rw [id_tensorHom, doubleBraiding_unit, Category.comp_id, t] at n
  have k : ((a : R) • doubleBraiding L D) ▷ A ≫ (α_ L D A).hom ≫ L ◁ ε_ A D = (α_ L D A).hom ≫ L ◁ ε_ A D := by
    rw [← cancel_epi (α_ L D A).inv, MonoidalLinear.smul_whiskerRight]; simpa using n.symm
  have e : (a : R) • doubleBraiding L D = 𝟙 _ := by
    apply (tensorRightHomEquiv (L ⊗ D) A D L).symm.injective
    simp only [tensorRightHomEquiv, Equiv.coe_fn_symm_mk]
    rw [← Category.assoc, ← Category.assoc, Category.assoc (((a : R) • doubleBraiding L D) ▷ A), k]
    simp
  rw [← e, smul_smul, Units.inv_mul, one_smul]

omit [MonoidalLinear R C] in
/-- **No map from the unit object to a charged object.** -/
theorem eq_zero_of_charge (hL : IsLine L) {A : C} {a : R} (h : doubleBraiding L A = a • 𝟙 _) (ha : IsUnit (a - 1))
    (f : 𝟙_ C ⟶ A) : f = 0 := by
  have n := doubleBraiding_natural (𝟙 L) f
  rw [id_tensorHom, doubleBraiding_unit, Category.id_comp, h, Linear.comp_smul, Category.comp_id] at n
  obtain ⟨b, hb⟩ := ha
  have z : L ◁ f = 0 := by
    have : (b : R) • (L ◁ f) = 0 := by rw [hb, sub_smul, one_smul, n, sub_self]
    rw [← one_smul R (L ◁ f), ← Units.inv_mul b, ← smul_smul, this, smul_zero]
  obtain ⟨D, _, _⟩ := hL
  have z' : (D ⊗ L) ◁ f = 0 := by
    rw [MonoidalCategory.tensor_whiskerLeft, z]; simp
  have z'' : 𝟙_ C ◁ f = 0 := by
    rw [← cancel_epi (ε_ L D ▷ 𝟙_ C), ← whisker_exchange, z']; simp
  rw [id_whiskerLeft] at z''
  rw [← cancel_mono (λ_ A).inv, ← cancel_epi (λ_ (𝟙_ C)).hom, z'']; simp

/-- **A dual holds the opposite charges.** If the sum of the `T j` is a dual of the sum of the `S i`, and `S i`, `T j` have
the charges `u ^ m i`, `u ^ n j`, then for every `S i` that is not zero there is a `j` with `m i + n j = 0`. -/
theorem exists_opposite_charge {ι κ : Type} [Finite κ] {S : ι → C} {T : κ → C} [HasBiproduct S] [HasBiproduct T]
    [ExactPairing (⨁ S) (⨁ T)] (hL : IsLine L) {u : Rˣ} (hu : ∀ m : ℤ, m ≠ 0 → IsUnit (((u ^ m : Rˣ) : R) - 1))
    {m : ι → ℤ} {n : κ → ℤ} (hS : ∀ i, doubleBraiding L (S i) = ((u ^ m i : Rˣ) : R) • 𝟙 _)
    (hT : ∀ j, doubleBraiding L (T j) = ((u ^ n j : Rˣ) : R) • 𝟙 _) (i : ι) (hi : 𝟙 (S i) ≠ 0) :
    ∃ j, m i + n j = 0 := by
  obtain ⟨j, f, hf⟩ := exists_partner (T := T) i hi
  refine ⟨j, by_contra fun h => hf ?_⟩
  refine eq_zero_of_charge hL (a := ((u ^ (m i + n j) : Rˣ) : R)) ?_ (hu _ h) f
  rw [zpow_add, Units.val_mul]
  exact scalar_tensor (hS i) (hT j)

end MathlibExt.ForceOfAStrand
