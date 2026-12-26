/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Moving a strand over other strands

In a braided category with exact pairings of `E` and `F` in both orders:

* `ov E r : r ⊗ E ⟶ E ⊗ r` takes a strand `E` over `r` to the left.
* `sh r : (F ⊗ r) ⊗ E ⟶ r` takes it over `r` and joins it to `F`.
* `cl r : (E ⊗ r) ⊗ F ⟶ r` takes `F` over `r` and joins it to `E`.

The theorems say how these behave when `r` starts with another strand `E` or `F`.
-/

namespace MathlibExt.StrandMoves

open CategoryTheory MonoidalCategory BraidedCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- the strand `E` passes over `r` to the left -/
def ov (E r : C) : r ⊗ E ⟶ E ⊗ r := (β_ E r).inv

theorem ov_natural (E : C) {r r' : C} (g : r ⟶ r') : g ▷ E ≫ ov E r' = ov E r ≫ E ◁ g :=
  braiding_inv_naturality_left g E

theorem ov_tensor (E r s : C) : ov E (r ⊗ s) =
    (α_ r s E).hom ≫ r ◁ ov E s ≫ (α_ r E s).inv ≫ ov E r ▷ s ≫ (α_ E r s).hom := by
  simp [ov, braiding_tensor_right_inv]

variable {E F : C} [ExactPairing E F]

/-- over `r`, then joined to `F` -/
def sh (r : C) : (F ⊗ r) ⊗ E ⟶ r :=
  (α_ F r E).hom ≫ F ◁ ov E r ≫ (α_ F E r).inv ≫ ε_ E F ▷ r ≫ (λ_ r).hom

theorem sh_natural {r r' : C} (g : r ⟶ r') :
    (F ◁ g) ▷ E ≫ sh (E := E) r' = sh r ≫ g := by
  unfold sh
  calc _ = 𝟙 _ ⊗≫ F ◁ (g ▷ E ≫ ov E r') ⊗≫ ε_ E F ▷ r' ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ F ◁ ov E r ⊗≫ ((F ⊗ E) ◁ g ≫ ε_ E F ▷ r') ⊗≫ 𝟙 _ := by rw [ov_natural]; monoidal
    _ = _ := by rw [whisker_exchange]; monoidal

/-- **I3** -/
theorem ov_sh (r : C) : ov E (F ⊗ r) ▷ E ≫ (α_ E (F ⊗ r) E).hom ≫ E ◁ sh (E := E) (F := F) r =
    (α_ (F ⊗ r) E E).hom ≫ (F ⊗ r) ◁ (β_ E E).hom ≫ (α_ (F ⊗ r) E E).inv ≫ sh (E := E) (F := F) r ▷ E ≫ ov E r := by
  have h := ov_natural E (sh (E := E) (F := F) r)
  rw [ov_tensor] at h
  rw [h]
  calc _ = 𝟙 _ ⊗≫ ov E (F ⊗ r) ▷ E ⊗≫ E ◁ sh (E := E) (F := F) r := by monoidal
    _ = 𝟙 _ ⊗≫ (F ⊗ r) ◁ ((β_ E E).hom ≫ (β_ E E).inv) ⊗≫ ov E (F ⊗ r) ▷ E ⊗≫ E ◁ sh (E := E) (F := F) r := by
        rw [Iso.hom_inv_id]; monoidal
    _ = _ := by rw [ov]; monoidal

/-- **I8** -/
theorem sh_T (r : C) : (((α_ F E r).inv ≫ (β_ F E).hom ▷ r ≫ (α_ E F r).hom) ▷ E ≫
    (α_ E (F ⊗ r) E).hom ≫ E ◁ sh (E := E) (F := F) r) = sh (E := E) (F := F) (E ⊗ r) := by
  have h : ε_ E F ▷ E ≫ (λ_ E).hom ≫ (ρ_ E).inv = (α_ F E E).hom ≫ F ◁ (β_ E E).hom ≫
      (α_ F E E).inv ≫ (β_ F E).hom ▷ E ≫ (α_ E F E).hom ≫ E ◁ ε_ E F := by
    have := braiding_naturality_left (ε_ E F) E
    rw [braiding_tensor_left_hom, braiding_tensorUnit_left] at this
    simpa using this
  unfold sh
  rw [ov_tensor]
  symm
  calc _ = 𝟙 _ ⊗≫ F ◁ E ◁ ov E r ⊗≫ F ◁ ov E E ▷ r ⊗≫
        (ε_ E F ▷ E ≫ (λ_ E).hom ≫ (ρ_ E).inv) ▷ r ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ F ◁ E ◁ ov E r ⊗≫ F ◁ ((β_ E E).inv ≫ (β_ E E).hom) ▷ r ⊗≫
        (β_ F E).hom ▷ E ▷ r ⊗≫ E ◁ ε_ E F ▷ r ⊗≫ 𝟙 _ := by rw [h, ov]; monoidal
    _ = 𝟙 _ ⊗≫ ((F ⊗ E) ◁ ov E r ≫ (β_ F E).hom ▷ (E ⊗ r)) ⊗≫ E ◁ ε_ E F ▷ r ⊗≫ 𝟙 _ := by
        rw [Iso.inv_hom_id]; monoidal
    _ = _ := by rw [whisker_exchange]; monoidal

variable [ExactPairing F E]

/-- `F` over `r`, then joined to `E` -/
def cl (r : C) : (E ⊗ r) ⊗ F ⟶ r :=
  (α_ E r F).hom ≫ E ◁ ov F r ≫ (α_ E F r).inv ≫ ε_ F E ▷ r ≫ (λ_ r).hom

/-- **I4** -/
theorem cl_E (r : C) : cl (E := E) (F := F) (E ⊗ r) =
    ((α_ E E r).inv ≫ (β_ E E).hom ▷ r ≫ (α_ E E r).hom) ▷ F ≫ (α_ E (E ⊗ r) F).hom ≫ E ◁ cl (E := E) (F := F) r := by
  have h : ε_ F E ▷ E ≫ (λ_ E).hom ≫ (ρ_ E).inv = (α_ E F E).hom ≫ E ◁ (β_ F E).hom ≫
      (α_ E E F).inv ≫ (β_ E E).hom ▷ F ≫ (α_ E E F).hom ≫ E ◁ ε_ F E := by
    have := braiding_naturality_left (ε_ F E) E
    rw [braiding_tensor_left_hom, braiding_tensorUnit_left] at this
    simpa using this
  unfold cl
  rw [ov_tensor]
  calc _ = 𝟙 _ ⊗≫ E ◁ E ◁ ov F r ⊗≫ E ◁ ov F E ▷ r ⊗≫
        (ε_ F E ▷ E ≫ (λ_ E).hom ≫ (ρ_ E).inv) ▷ r ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ E ◁ E ◁ ov F r ⊗≫ E ◁ ((β_ F E).inv ≫ (β_ F E).hom) ▷ r ⊗≫
        (β_ E E).hom ▷ F ▷ r ⊗≫ E ◁ ε_ F E ▷ r ⊗≫ 𝟙 _ := by rw [h, ov]; monoidal
    _ = 𝟙 _ ⊗≫ ((E ⊗ E) ◁ ov F r ≫ (β_ E E).hom ▷ (F ⊗ r)) ⊗≫ E ◁ ε_ F E ▷ r ⊗≫ 𝟙 _ := by
        rw [Iso.inv_hom_id]; monoidal
    _ = _ := by rw [whisker_exchange]; monoidal

/-- **I5** -/
theorem cl_sh (r : C) : cl (E := E) (F := F) (F ⊗ r) ▷ E ≫ sh (E := E) (F := F) r =
    (α_ (E ⊗ (F ⊗ r)) F E).hom ≫ (E ⊗ (F ⊗ r)) ◁ (β_ F E).hom ≫ (α_ (E ⊗ (F ⊗ r)) E F).inv ≫
      ((α_ E (F ⊗ r) E).hom ≫ E ◁ sh (E := E) (F := F) r) ▷ F ≫ cl (E := E) (F := F) r := by
  have h := ov_natural F (sh (E := E) (F := F) r)
  rw [ov_tensor] at h
  symm
  calc _ = 𝟙 _ ⊗≫ E ◁ (F ⊗ r) ◁ (β_ F E).hom ⊗≫ E ◁ (sh (E := E) (F := F) r ▷ F ≫ ov F r) ⊗≫ ε_ F E ▷ r ⊗≫ 𝟙 _ := by
        rw [cl]; monoidal
    _ = 𝟙 _ ⊗≫ E ◁ (F ⊗ r) ◁ ((β_ F E).hom ≫ (β_ F E).inv) ⊗≫ E ◁ ov F (F ⊗ r) ▷ E ⊗≫
        ((E ⊗ F) ◁ sh (E := E) (F := F) r ≫ ε_ F E ▷ r) ⊗≫ 𝟙 _ := by rw [h, ov]; monoidal
    _ = _ := by rw [Iso.hom_inv_id, whisker_exchange, cl]; monoidal

/-- **I7** -/
theorem sh_cl (r : C) : (ρ_ (E ⊗ (F ⊗ r))).inv ≫ (E ⊗ (F ⊗ r)) ◁ η_ E F ≫
    (α_ (E ⊗ (F ⊗ r)) E F).inv ≫ ((α_ E (F ⊗ r) E).hom ≫ E ◁ sh (E := E) (F := F) r) ▷ F ≫ cl (E := E) (F := F) r =
      (α_ E F r).inv ≫ ε_ F E ▷ r ≫ (λ_ r).hom := by
  have h : r ◁ η_ E F ≫ (α_ r E F).inv ≫ ov E r ▷ F ≫ (α_ E r F).hom ≫ E ◁ ov F r =
      (ρ_ r).hom ≫ (λ_ r).inv ≫ η_ E F ▷ r ≫ (α_ E F r).hom := by
    have := braiding_inv_naturality_right r (η_ E F)
    rw [braiding_tensor_left_inv, braiding_inv_tensorUnit_left] at this
    rw [← cancel_mono (α_ E F r).inv]
    simpa [ov] using this
  calc _ = 𝟙 _ ⊗≫ E ◁ F ◁ (r ◁ η_ E F ≫ (α_ r E F).inv ≫ ov E r ▷ F ≫ (α_ E r F).hom ≫ E ◁ ov F r) ⊗≫
        E ◁ ε_ E F ▷ F ▷ r ⊗≫ ε_ F E ▷ r ⊗≫ 𝟙 _ := by
        unfold cl sh
        calc _ = 𝟙 _ ⊗≫ E ◁ F ◁ r ◁ η_ E F ⊗≫ E ◁ F ◁ ov E r ▷ F ⊗≫
              E ◁ (ε_ E F ▷ (r ⊗ F) ≫ 𝟙_ C ◁ ov F r) ⊗≫ ε_ F E ▷ r ⊗≫ 𝟙 _ := by monoidal
          _ = _ := by rw [← whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ E ◁ (F ◁ η_ E F ≫ (α_ F E F).inv ≫ ε_ E F ▷ F) ▷ r ⊗≫ ε_ F E ▷ r ⊗≫ 𝟙 _ := by
        rw [h]; monoidal
    _ = _ := by rw [ExactPairing.coevaluation_evaluation]; monoidal

/-- a new pair of strands `E F`, joined to a strand on the right -/
theorem cup_sh {E F : C} [ExactPairing E F] (r : C) :
    ((λ_ r).inv ≫ η_ E F ▷ r ≫ (α_ E F r).hom) ▷ E ≫ (α_ E (F ⊗ r) E).hom ≫
      E ◁ sh (E := E) (F := F) r = ov E r := by
  unfold sh
  calc _ = 𝟙 _ ⊗≫ (η_ E F ▷ (r ⊗ E) ≫ (E ⊗ F) ◁ ov E r) ⊗≫ E ◁ ε_ E F ▷ r ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ 𝟙_ C ◁ ov E r ⊗≫ (η_ E F ▷ E ≫ (α_ E F E).hom ≫ E ◁ ε_ E F) ▷ r ⊗≫ 𝟙 _ := by
        rw [← whisker_exchange]; monoidal
    _ = _ := by rw [ExactPairing.evaluation_coevaluation]; monoidal

end MathlibExt.StrandMoves
