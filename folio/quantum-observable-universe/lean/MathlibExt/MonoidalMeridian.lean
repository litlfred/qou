/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Monoidal.CoherenceLemmas
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The unit endomorphisms of a monoidal category beside a strand, and the meridian map

For an endomorphism `X` of the unit and an object `A`, `sideR A X` and `sideL A X` put `X` on the two
sides of `A`. A cup `𝟙 ⟶ A ⊗ B` and a cap `A ⊗ B ⟶ 𝟙` close an endomorphism of `A` (`closeR`) or of
`B` (`closeL`). The meridian map takes `X` to the loop with `X` between its two strands.
-/

namespace MathlibExt.Meridian

open CategoryTheory MonoidalCategory

universe v w

variable {D : Type w} [Category.{v} D] [MonoidalCategory D]

/-- `X` on the left of `A` -/
def sideR (A : D) (X : 𝟙_ D ⟶ 𝟙_ D) : A ⟶ A := (λ_ A).inv ≫ X ▷ A ≫ (λ_ A).hom

/-- `X` on the right of `A` -/
def sideL (A : D) (X : 𝟙_ D ⟶ 𝟙_ D) : A ⟶ A := (ρ_ A).inv ≫ A ◁ X ≫ (ρ_ A).hom

theorem sideR_comp (A : D) (X Y : 𝟙_ D ⟶ 𝟙_ D) : sideR A (X ≫ Y) = sideR A X ≫ sideR A Y := by
  simp [sideR]

theorem sideL_comp (A : D) (X Y : 𝟙_ D ⟶ 𝟙_ D) : sideL A (X ≫ Y) = sideL A X ≫ sideL A Y := by
  simp [sideL]

@[simp] theorem sideR_id (A : D) : sideR A (𝟙 _) = 𝟙 A := by simp [sideR]

@[simp] theorem sideL_id (A : D) : sideL A (𝟙 _) = 𝟙 A := by simp [sideL]

theorem sideR_natural {A B : D} (f : A ⟶ B) (X : 𝟙_ D ⟶ 𝟙_ D) : sideR A X ≫ f = f ≫ sideR B X := by
  simp only [sideR, Category.assoc]
  rw [← leftUnitor_naturality, ← whisker_exchange_assoc, leftUnitor_inv_naturality_assoc]

theorem sideL_natural {A B : D} (f : A ⟶ B) (X : 𝟙_ D ⟶ 𝟙_ D) : sideL A X ≫ f = f ≫ sideL B X := by
  simp only [sideL, Category.assoc]
  rw [← rightUnitor_naturality, whisker_exchange_assoc, rightUnitor_inv_naturality_assoc]

theorem sideR_unit (X : 𝟙_ D ⟶ 𝟙_ D) : sideR (𝟙_ D) X = X := by
  rw [sideR, unitors_equal, rightUnitor_naturality, unitors_inv_equal, Iso.inv_hom_id_assoc]

theorem sideL_unit (X : 𝟙_ D ⟶ 𝟙_ D) : sideL (𝟙_ D) X = X := by
  rw [sideL, ← unitors_equal, leftUnitor_naturality, ← unitors_inv_equal, Iso.inv_hom_id_assoc]

variable {A B : D}

theorem sideR_whisker (X : 𝟙_ D ⟶ 𝟙_ D) : sideR A X ▷ B = sideR (A ⊗ B) X := by
  unfold sideR; monoidal

theorem whisker_sideL (X : 𝟙_ D ⟶ 𝟙_ D) : A ◁ sideL B X = sideL (A ⊗ B) X := by
  unfold sideL; monoidal

theorem whisker_mid (X : 𝟙_ D ⟶ 𝟙_ D) : A ◁ sideR B X = sideL A X ▷ B := by
  unfold sideL sideR; monoidal

/-- close an endomorphism of `A` -/
def closeR (cup : 𝟙_ D ⟶ A ⊗ B) (cap : A ⊗ B ⟶ 𝟙_ D) (Y : A ⟶ A) : 𝟙_ D ⟶ 𝟙_ D :=
  cup ≫ Y ▷ B ≫ cap

/-- close an endomorphism of `B` -/
def closeL (cup : 𝟙_ D ⟶ A ⊗ B) (cap : A ⊗ B ⟶ 𝟙_ D) (Y : B ⟶ B) : 𝟙_ D ⟶ 𝟙_ D :=
  cup ≫ A ◁ Y ≫ cap

/-- **The meridian map**: the loop of `cup` and `cap` with `X` between its two strands -/
def meridian (cup : 𝟙_ D ⟶ A ⊗ B) (cap : A ⊗ B ⟶ 𝟙_ D) (X : 𝟙_ D ⟶ 𝟙_ D) : 𝟙_ D ⟶ 𝟙_ D :=
  closeR cup cap (sideL A X)

variable {cup : 𝟙_ D ⟶ A ⊗ B} {cap : A ⊗ B ⟶ 𝟙_ D}

theorem closeL_sideR (X : 𝟙_ D ⟶ 𝟙_ D) : closeL cup cap (sideR B X) = meridian cup cap X := by
  rw [closeL, whisker_mid]; rfl

theorem closeR_sideR_comp (X : 𝟙_ D ⟶ 𝟙_ D) (Y : A ⟶ A) :
    closeR cup cap (sideR A X ≫ Y) = X ≫ closeR cup cap Y := by
  rw [closeR, comp_whiskerRight, sideR_whisker, Category.assoc, ← Category.assoc cup,
    ← sideR_natural, sideR_unit, Category.assoc]; rfl

theorem closeL_sideL_comp (X : 𝟙_ D ⟶ 𝟙_ D) (Y : B ⟶ B) :
    closeL cup cap (sideL B X ≫ Y) = X ≫ closeL cup cap Y := by
  rw [closeL, MonoidalCategory.whiskerLeft_comp, whisker_sideL, Category.assoc, ← Category.assoc cup,
    ← sideL_natural, sideL_unit, Category.assoc]; rfl

theorem closeR_id : closeR cup cap (𝟙 A) = cup ≫ cap := by simp [closeR]

theorem closeL_id : closeL cup cap (𝟙 B) = cup ≫ cap := by simp [closeL]

section Linear

variable [Preadditive D] [MonoidalPreadditive D]

theorem sideR_add (X Y : 𝟙_ D ⟶ 𝟙_ D) : sideR A (X + Y) = sideR A X + sideR A Y := by simp [sideR]

theorem sideL_add (X Y : 𝟙_ D ⟶ 𝟙_ D) : sideL A (X + Y) = sideL A X + sideL A Y := by simp [sideL]

theorem closeR_add (X Y : A ⟶ A) :
    closeR cup cap (X + Y) = closeR cup cap X + closeR cup cap Y := by simp [closeR]

theorem closeL_add (X Y : B ⟶ B) :
    closeL cup cap (X + Y) = closeL cup cap X + closeL cup cap Y := by simp [closeL]

variable {R : Type*} [CommRing R] [Linear R D] [MonoidalLinear R D]

theorem sideR_smul (r : R) (X : 𝟙_ D ⟶ 𝟙_ D) : sideR A (r • X) = r • sideR A X := by simp [sideR]

theorem sideL_smul (r : R) (X : 𝟙_ D ⟶ 𝟙_ D) : sideL A (r • X) = r • sideL A X := by simp [sideL]

theorem closeR_smul (r : R) (X : A ⟶ A) : closeR cup cap (r • X) = r • closeR cup cap X := by
  simp [closeR]

theorem closeL_smul (r : R) (X : B ⟶ B) : closeL cup cap (r • X) = r • closeL cup cap X := by
  simp [closeL]

/-- `X` on the left of `A`, as an algebra map -/
def sideRHom (R : Type*) [CommRing R] [Linear R D] [MonoidalLinear R D] (A : D) :
    End (𝟙_ D) →ₐ[R] End A where
  toFun X := End.of (sideR A X.asHom)
  map_one' := End.ext (sideR_id A)
  map_mul' X Y := End.ext (sideR_comp A Y.asHom X.asHom)
  map_zero' := End.ext (by simp [sideR])
  map_add' X Y := End.ext (sideR_add X.asHom Y.asHom)
  commutes' r := by
    simp only [Algebra.algebraMap_eq_smul_one]
    refine End.ext ?_
    change sideR A (r • 𝟙 _) = r • 𝟙 _
    rw [sideR_smul, sideR_id]

/-- `X` on the right of `A`, as an algebra map -/
def sideLHom (R : Type*) [CommRing R] [Linear R D] [MonoidalLinear R D] (A : D) :
    End (𝟙_ D) →ₐ[R] End A where
  toFun X := End.of (sideL A X.asHom)
  map_one' := End.ext (sideL_id A)
  map_mul' X Y := End.ext (sideL_comp A Y.asHom X.asHom)
  map_zero' := End.ext (by simp [sideL])
  map_add' X Y := End.ext (sideL_add X.asHom Y.asHom)
  commutes' r := by
    simp only [Algebra.algebraMap_eq_smul_one]
    refine End.ext ?_
    change sideL A (r • 𝟙 _) = r • 𝟙 _
    rw [sideL_smul, sideL_id]

/-- `closeR` as a linear map -/
def closeRL (R : Type*) [CommRing R] [Linear R D] [MonoidalLinear R D]
    (cup : 𝟙_ D ⟶ A ⊗ B) (cap : A ⊗ B ⟶ 𝟙_ D) : End A →ₗ[R] End (𝟙_ D) where
  toFun Y := End.of (closeR cup cap Y.asHom)
  map_add' X Y := End.ext (closeR_add X.asHom Y.asHom)
  map_smul' r X := End.ext (closeR_smul r X.asHom)

/-- `closeL` as a linear map -/
def closeLL (R : Type*) [CommRing R] [Linear R D] [MonoidalLinear R D]
    (cup : 𝟙_ D ⟶ A ⊗ B) (cap : A ⊗ B ⟶ 𝟙_ D) : End B →ₗ[R] End (𝟙_ D) where
  toFun Y := End.of (closeL cup cap Y.asHom)
  map_add' X Y := End.ext (closeL_add X.asHom Y.asHom)
  map_smul' r X := End.ext (closeL_smul r X.asHom)

/-- the meridian map as a linear map -/
def meridianL (R : Type*) [CommRing R] [Linear R D] [MonoidalLinear R D]
    (cup : 𝟙_ D ⟶ A ⊗ B) (cap : A ⊗ B ⟶ 𝟙_ D) : End (𝟙_ D) →ₗ[R] End (𝟙_ D) :=
  closeRL R cup cap ∘ₗ (sideLHom R A).toLinearMap

end Linear

end MathlibExt.Meridian
