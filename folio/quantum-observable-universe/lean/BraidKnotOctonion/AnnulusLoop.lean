/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.AnnulusCurl
import Mathlib.CategoryTheory.Monoidal.Rigid.Braided

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The two loops of a framed pairing

For a pairing `η : 𝟙 ⟶ F ⊗ E`, `ε : E ⊗ F ⟶ 𝟙` whose double crossing is a scalar `v²` on the cup and on
the cap, there are two loops of value `δ`: one with `E` on the left (`cupE`, `ε`) and one with `F` on
the left (`η`, `capF`). A crossing closed by either loop has the value `v` or `v⁻¹`.
-/

namespace QOU.OrientedSkein.AnnulusRow

open CategoryTheory MonoidalCategory BraidedCategory

universe r v w

variable {R : Type r} [CommRing R] {C : Type w} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]

theorem ptrL_scale {A B W : C} (a b : R) (cup : 𝟙_ C ⟶ A ⊗ B) (cap : A ⊗ B ⟶ 𝟙_ C)
    (x : B ⊗ W ⟶ B ⊗ W) : ptrL (a • cup) (b • cap) x = (a * b) • ptrL cup cap x := by
  simp [ptrL, smul_smul, mul_comm b a]

theorem ptrR_scale {A B W : C} (a b : R) (cup : 𝟙_ C ⟶ A ⊗ B) (cap : A ⊗ B ⟶ 𝟙_ C)
    (x : A ⊗ W ⟶ A ⊗ W) : ptrR (a • cup) (b • cap) x = (a * b) • ptrR cup cap x := by
  simp [ptrR, smul_smul, mul_comm b a]

variable (v : Rˣ) (E F : C) [ExactPairing F E]

/-- the cup of the loop with `E` on the left -/
def cupE : 𝟙_ C ⟶ E ⊗ F := ((v⁻¹ : Rˣ) : R) • (η_ F E ≫ (β_ F E).hom)

/-- the cap of the loop with `F` on the left -/
def capF : F ⊗ E ⟶ 𝟙_ C := ((v⁻¹ : Rˣ) : R) • ((β_ F E).hom ≫ ε_ F E)

variable {v E F}

theorem loopF_E : ptrL (η_ F E) (capF v E F) (β_ E E).hom = ((v⁻¹ : Rˣ) : R) • 𝟙 E := by
  have := ptrL_scale (1 : R) ((v⁻¹ : Rˣ) : R) (η_ F E) ((β_ F E).hom ≫ ε_ F E) (β_ E E).hom
  rw [one_smul, one_mul, ptrL_curl] at this
  exact this

theorem loopF_F (hev : (β_ E F).hom ≫ (β_ F E).hom ≫ ε_ F E = ((v : R) * v) • ε_ F E) :
    ptrR (η_ F E) (capF v E F) (β_ F F).inv = (v : R) • 𝟙 F := by
  have h : capF v E F = (v : R) • ((β_ E F).inv ≫ ε_ F E) := by
    have := congrArg (fun f => ((v⁻¹ : Rˣ) : R) • ((β_ E F).inv ≫ f)) hev
    beta_reduce at this
    rw [Iso.inv_hom_id_assoc, Linear.comp_smul, smul_smul, ← mul_assoc, v.inv_mul, one_mul] at this
    exact this
  have := ptrR_scale (1 : R) (v : R) (η_ F E) ((β_ E F).inv ≫ ε_ F E) (β_ F F).inv
  rw [one_smul, one_mul, ptrR_curl] at this
  rw [h, this]

theorem cupE_eq (hcoev : η_ F E ≫ (β_ F E).hom ≫ (β_ E F).hom = ((v : R) * v) • η_ F E) :
    cupE v E F = (v : R) • (η_ F E ≫ (β_ E F).inv) := by
  have := congrArg (fun f => ((v⁻¹ : Rˣ) : R) • (f ≫ (β_ E F).inv)) hcoev
  beta_reduce at this
  rw [Category.assoc, Category.assoc, Iso.hom_inv_id, Category.comp_id, Linear.smul_comp, smul_smul,
    ← mul_assoc, v.inv_mul, one_mul] at this
  exact this

theorem loopE_E (hcoev : η_ F E ≫ (β_ F E).hom ≫ (β_ E F).hom = ((v : R) * v) • η_ F E) :
    ptrR (cupE v E F) (ε_ F E) (β_ E E).inv = (v : R) • 𝟙 E := by
  have h := @ptrR_curl C _ _ _ E F (exactPairing_swap F E)
  have e : (β_ F E).inv ≫ @ExactPairing.evaluation C _ _ E F (exactPairing_swap F E) = ε_ F E :=
    Iso.inv_hom_id_assoc _ _
  rw [e] at h
  have := ptrR_scale (v : R) (1 : R) (η_ F E ≫ (β_ E F).inv) (ε_ F E) (β_ E E).inv
  rw [one_smul, mul_one] at this
  rw [cupE_eq hcoev, this]
  exact congrArg _ h

theorem loopE_F (hcoev : η_ F E ≫ (β_ F E).hom ≫ (β_ E F).hom = ((v : R) * v) • η_ F E)
    (hev : (β_ E F).hom ≫ (β_ F E).hom ≫ ε_ F E = ((v : R) * v) • ε_ F E) :
    ptrL (cupE v E F) (ε_ F E) (β_ F F).hom = ((v⁻¹ : Rˣ) : R) • 𝟙 F := by
  have h := @ptrL_curl C _ _ _ E F (exactPairing_swap F E)
  have e : (β_ E F).hom ≫ @ExactPairing.evaluation C _ _ E F (exactPairing_swap F E) =
    ((v : R) * v) • ε_ F E := hev
  rw [e] at h
  have h1 := ptrL_scale (1 : R) ((v : R) * v) (η_ F E ≫ (β_ E F).inv) (ε_ F E) (β_ F F).hom
  rw [one_smul, one_mul] at h1
  have h2 : ((v : R) * v) • ptrL (η_ F E ≫ (β_ E F).inv) (ε_ F E) (β_ F F).hom = 𝟙 F := h1.symm.trans h
  have := ptrL_scale (v : R) (1 : R) (η_ F E ≫ (β_ E F).inv) (ε_ F E) (β_ F F).hom
  rw [one_smul, mul_one] at this
  rw [cupE_eq hcoev, this, ← h2, smul_smul, ← mul_assoc, v.inv_mul, one_mul]

theorem loopE {δ : R} (h : η_ F E ≫ (β_ F E).hom ≫ ε_ F E = ((v : R) * δ) • 𝟙 _) :
    cupE v E F ≫ ε_ F E = δ • 𝟙 (𝟙_ C) := by
  rw [cupE, Linear.smul_comp, Category.assoc, h, smul_smul, ← mul_assoc, v.inv_mul, one_mul]

theorem loopF {δ : R} (h : η_ F E ≫ (β_ F E).hom ≫ ε_ F E = ((v : R) * δ) • 𝟙 _) :
    η_ F E ≫ capF v E F = δ • 𝟙 (𝟙_ C) := by
  rw [capF, Linear.comp_smul, h, smul_smul, ← mul_assoc, v.inv_mul, one_mul]

end QOU.OrientedSkein.AnnulusRow
