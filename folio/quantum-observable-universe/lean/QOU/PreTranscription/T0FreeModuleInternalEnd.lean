/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import Mathlib.CategoryTheory.Monoidal.Mon_

/-!
# The free module `B` has internal end `B` (pre-transcription stage T0)

Prediction P1 of `docs/audits/2026-12-19-podles-pullback-before-tau.md` §3c, preregistered before
this file was written. Let `B` be a monoid in a monoidal category `C`, and let `C` act on right
`B`-modules by `X ⊙ N = X ⊗ N`. The internal end of the free module `B` is `B` itself, with the
multiplication of `B` as the universal action map.

This file proves the universal property behind that statement directly, without building the
module category. Maps `c ⟶ B` correspond one to one with right `B`-linear maps `c ⊗ B ⟶ B`
(`freeLift_freeAct`, `freeAct_freeLift`). Under this correspondence, the multiplication and unit
that the internal end induces are `μ` and `η` (`freeLift_mul`, `freeLift_one`).

Literature: Ostrik, math/0111139; Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories* (2015),
ch. 7. After τ, with `B = O(S²_{q,c})`, this is the identification of the internal end with the
Podleś sphere. Only the choice of `B` needs τ.
-/

namespace QOU.PreTranscription.FreeModuleInternalEnd

open CategoryTheory MonoidalCategory MonObj

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {B : C} [MonObj B]

/-- A map `c ⊗ B ⟶ B` is right `B`-linear. -/
def IsRightLinear {c : C} (g : c ⊗ B ⟶ B) : Prop :=
  (g ▷ B) ≫ μ = (α_ c B B).hom ≫ (c ◁ μ) ≫ g

/-- The right `B`-linear map induced by `h : c ⟶ B`. -/
def freeAct {c : C} (h : c ⟶ B) : c ⊗ B ⟶ B := (h ▷ B) ≫ μ

/-- The map `c ⟶ B` read off from `g : c ⊗ B ⟶ B` by inserting the unit. -/
def freeLift {c : C} (g : c ⊗ B ⟶ B) : c ⟶ B := (ρ_ c).inv ≫ (c ◁ η) ≫ g

theorem freeAct_isRightLinear {c : C} (h : c ⟶ B) : IsRightLinear (freeAct h) := by
  unfold IsRightLinear freeAct
  rw [comp_whiskerRight, Category.assoc, MonObj.mul_assoc]
  rw [associator_naturality_left_assoc, ← whisker_exchange_assoc]

theorem freeLift_freeAct {c : C} (h : c ⟶ B) : freeLift (freeAct h) = h := by
  unfold freeLift freeAct
  rw [whisker_exchange_assoc, MonObj.mul_one, rightUnitor_naturality, Iso.inv_hom_id_assoc]

theorem freeAct_freeLift {c : C} (g : c ⊗ B ⟶ B) (hg : IsRightLinear g) :
    freeAct (freeLift g) = g := by
  unfold freeAct freeLift
  unfold IsRightLinear at hg
  rw [comp_whiskerRight, comp_whiskerRight, Category.assoc, Category.assoc, hg,
    associator_naturality_middle_assoc, ← whiskerLeft_comp_assoc, MonObj.one_mul]
  monoidal

/-- Uniqueness: a map whose induced action is `g` is `freeLift g`. -/
theorem eq_freeLift {c : C} (g : c ⊗ B ⟶ B) (h : c ⟶ B) (e : freeAct h = g) :
    h = freeLift g := by
  rw [← e, freeLift_freeAct]

/-- The multiplication induced on the internal end (`α ≫ E ◁ ev ≫ ev`, with `ev = μ`) is `μ`. -/
theorem freeLift_mul : freeLift ((α_ B B B).hom ≫ (B ◁ μ) ≫ μ) = (μ : B ⊗ B ⟶ B) := by
  rw [← MonObj.mul_assoc]
  exact freeLift_freeAct (B := B) μ

/-- The unit induced on the internal end (the lift of `λ`) is `η`. -/
theorem freeLift_one : freeLift (λ_ B).hom = (η : 𝟙_ C ⟶ B) := by
  unfold freeLift
  rw [leftUnitor_naturality, unitors_equal, Iso.inv_hom_id_assoc]

end QOU.PreTranscription.FreeModuleInternalEnd
