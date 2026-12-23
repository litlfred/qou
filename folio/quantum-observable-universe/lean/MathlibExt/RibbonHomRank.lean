/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.RibbonVerlinde
import Mathlib.RingTheory.LocalRing.Module

set_option autoImplicit false

/-!
# Ranks of morphism modules

* `RibbonTrace.IsSplit.homEquivRight`, `homEquivLeft`: morphisms into or out of a direct sum are
  pairs of morphisms;
* `tensorRightHomLinearEquiv`: the adjunction `(X ⊗ Y ⟶ Z) ≃ (X ⟶ Z ⊗ Y')` of a dual pair is linear;
* `IsModularFamily.free_hom`: over a local ring the modules `V l ⟶ X` are free of finite rank, so
  every object is a direct sum of members of the family (`IsModularFamily.exists_isSumOf`).

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, II.4
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory RibbonTrace

section Linear

variable {R : Type*} [CommRing R] {C : Type*} [Category C] [Preadditive C] [Linear R C]

variable (R) in
theorem RibbonTrace.IsSplit.homEquivRight {W P Q : C} (h : IsSplit W P Q) (Y : C) :
    Nonempty ((Y ⟶ W) ≃ₗ[R] (Y ⟶ P) × (Y ⟶ Q)) := by
  obtain ⟨i₁, r₁, i₂, r₂, h₁, h₂, hW⟩ := h
  have h12 : i₁ ≫ r₂ = 0 := by
    have := congrArg (fun f => i₁ ≫ f ≫ r₂) hW
    simp only [Preadditive.add_comp, Preadditive.comp_add, Category.assoc, h₂, Category.comp_id,
      Category.id_comp] at this
    rw [← Category.assoc, h₁, Category.id_comp] at this
    exact add_eq_left.1 this
  have h21 : i₂ ≫ r₁ = 0 := by
    have := congrArg (fun f => i₂ ≫ f ≫ r₁) hW
    simp only [Preadditive.add_comp, Preadditive.comp_add, Category.assoc, h₁, Category.comp_id,
      Category.id_comp] at this
    rw [← Category.assoc i₂ r₂, h₂, Category.id_comp] at this
    exact add_eq_left.1 this
  exact ⟨{
    toFun := fun f => (f ≫ r₁, f ≫ r₂)
    map_add' := fun f g => by simp [Preadditive.add_comp]
    map_smul' := fun c f => by simp [Linear.smul_comp]
    invFun := fun p => p.1 ≫ i₁ + p.2 ≫ i₂
    left_inv := fun f => by
      show (f ≫ r₁) ≫ i₁ + (f ≫ r₂) ≫ i₂ = f
      rw [Category.assoc, Category.assoc, ← Preadditive.comp_add, hW, Category.comp_id]
    right_inv := fun p => by
      ext <;> simp [Preadditive.add_comp, h₁, h₂, h12, h21] }⟩

variable (R) in
theorem RibbonTrace.IsSplit.homEquivLeft {W P Q : C} (h : IsSplit W P Q) (Y : C) :
    Nonempty ((W ⟶ Y) ≃ₗ[R] (P ⟶ Y) × (Q ⟶ Y)) := by
  obtain ⟨i₁, r₁, i₂, r₂, h₁, h₂, hW⟩ := h
  have h12 : i₁ ≫ r₂ = 0 := by
    have := congrArg (fun f => i₁ ≫ f ≫ r₂) hW
    simp only [Preadditive.add_comp, Preadditive.comp_add, Category.assoc, h₂, Category.comp_id,
      Category.id_comp] at this
    rw [← Category.assoc, h₁, Category.id_comp] at this
    exact add_eq_left.1 this
  have h21 : i₂ ≫ r₁ = 0 := by
    have := congrArg (fun f => i₂ ≫ f ≫ r₁) hW
    simp only [Preadditive.add_comp, Preadditive.comp_add, Category.assoc, h₁, Category.comp_id,
      Category.id_comp] at this
    rw [← Category.assoc i₂ r₂, h₂, Category.id_comp] at this
    exact add_eq_left.1 this
  exact ⟨{
    toFun := fun f => (i₁ ≫ f, i₂ ≫ f)
    map_add' := fun f g => by simp [Preadditive.comp_add]
    map_smul' := fun c f => by simp [Linear.comp_smul]
    invFun := fun p => r₁ ≫ p.1 + r₂ ≫ p.2
    left_inv := fun f => by
      show r₁ ≫ i₁ ≫ f + r₂ ≫ i₂ ≫ f = f
      rw [← Category.assoc, ← Category.assoc, ← Preadditive.add_comp, hW, Category.id_comp]
    right_inv := fun p => by
      ext <;> simp [Preadditive.comp_add, reassoc_of% h₁, reassoc_of% h₂, reassoc_of% h12,
        reassoc_of% h21] }⟩

variable [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C]

omit [Linear R C] [MonoidalLinear R C] in
theorem RibbonTrace.IsSplit.whiskerLeft {W P Q : C} (h : IsSplit W P Q) (Z : C) :
    IsSplit (Z ⊗ W) (Z ⊗ P) (Z ⊗ Q) := by
  obtain ⟨i₁, r₁, i₂, r₂, h₁, h₂, hW⟩ := h
  refine ⟨Z ◁ i₁, Z ◁ r₁, Z ◁ i₂, Z ◁ r₂, ?_, ?_, ?_⟩
  · rw [← MonoidalCategory.whiskerLeft_comp, h₁, whiskerLeft_id]
  · rw [← MonoidalCategory.whiskerLeft_comp, h₂, whiskerLeft_id]
  · rw [← MonoidalCategory.whiskerLeft_comp, ← MonoidalCategory.whiskerLeft_comp,
      ← MonoidalPreadditive.whiskerLeft_add, hW, whiskerLeft_id]

variable (R) in
/-- The adjunction of a dual pair on morphisms, as a linear equivalence. -/
noncomputable def tensorRightHomLinearEquiv (X Y Y' Z : C) [ExactPairing Y Y'] :
    (X ⊗ Y ⟶ Z) ≃ₗ[R] (X ⟶ Z ⊗ Y') :=
  { tensorRightHomEquiv X Y Y' Z with
    map_add' := fun f g => by
      simp [tensorRightHomEquiv, MonoidalPreadditive.add_whiskerRight, Preadditive.comp_add]
    map_smul' := fun c f => by
      simp [tensorRightHomEquiv, MonoidalLinear.smul_whiskerRight, Linear.comp_smul] }

/-- Composition with isomorphisms. -/
def homCongrLinear {X X' Y Y' : C} (e : X ≅ X') (e' : Y ≅ Y') : (X ⟶ Y) ≃ₗ[R] (X' ⟶ Y') :=
  { e.homCongr e' with
    map_add' := fun f g => by simp [Preadditive.comp_add, Preadditive.add_comp]
    map_smul' := fun c f => by simp [Linear.comp_smul, Linear.smul_comp] }

end Linear

variable {R : Type*} [CommRing R] {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C] [Preadditive C] [Linear R C] [MonoidalPreadditive C]
  [MonoidalLinear R C]

namespace IsModularFamily

variable {I : Type*} [Fintype I] [DecidableEq I] {V : I → C} (h : IsModularFamily R V)
include h

/-- Over a local ring the modules `V l ⟶ X` are free of finite rank. -/
theorem free_hom [IsLocalRing R] (X : C) (l : I) :
    Module.Finite R (V l ⟶ X) ∧ Module.Free R (V l ⟶ X) := by
  obtain ⟨J, _, β, w, hβ⟩ := h.exists_dual_basis X l
  haveI : Module.Finite R (V l ⟶ X) :=
    Module.Finite.of_surjective (Fintype.linearCombination R w) fun f =>
      ⟨β f, by rw [Fintype.linearCombination_apply]; exact (hβ f).symm⟩
  haveI : Module.Projective R (V l ⟶ X) :=
    Module.Projective.of_split β (Fintype.linearCombination R w) (LinearMap.ext fun f => by
      show Fintype.linearCombination R w (β f) = f
      rw [Fintype.linearCombination_apply]; exact (hβ f).symm)
  exact ⟨inferInstance, Module.free_of_flat_of_isLocalRing⟩

/-- **Semisimplicity over a local ring**: every object is a finite direct sum of members of the
family. -/
theorem exists_isSumOf [IsLocalRing R] (X : C) :
    IsSumOf V X fun l => Module.finrank R (V l ⟶ X) :=
  haveI := fun l => (h.free_hom X l).2
  (h.isSumOf_finrank X).1

end IsModularFamily

end MathlibExt
