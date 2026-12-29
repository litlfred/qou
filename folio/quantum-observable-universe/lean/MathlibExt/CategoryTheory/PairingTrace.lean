/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Ring.Equiv
import MathlibExt.CategoryTheory.KaroubiMonoidal

/-!
# The trace of an endomorphism of a dualizable object in a braided category

`pairTr X X' f = ε ∘ β ∘ (f ⊗ id) ∘ η` for a duality `(X, X')`. It is cyclic
(`pairTr_comp_comm`), so it does not depend on the chosen dual (`pairTr_indep`); it is additive
for a biadditive tensor product; and it splits over a decomposition of `X` into two summands of
which the second need only have a dual in the Karoubi envelope (`pairTr_split`).
-/

set_option autoImplicit false

namespace MathlibExt.PairingTrace

open CategoryTheory MonoidalCategory Idempotents

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The trace `𝟙 → X ⊗ X' → X ⊗ X' → X' ⊗ X → 𝟙` of `f : X ⟶ X`. -/
def pairTr (X X' : C) [ExactPairing X X'] (f : X ⟶ X) : 𝟙_ C ⟶ 𝟙_ C :=
  η_ X X' ≫ f ▷ X' ≫ (β_ X X').hom ≫ ε_ X X'

/-- **Cyclicity**: `tr_X (f ≫ g) = tr_Y (g ≫ f)`. -/
theorem pairTr_comp_comm {X Y : C} (X' Y' : C) [ExactPairing X X'] [ExactPairing Y Y']
    (f : X ⟶ Y) (g : Y ⟶ X) : pairTr X X' (f ≫ g) = pairTr Y Y' (g ≫ f) := by
  letI : HasRightDual X := ⟨X'⟩
  letI : HasRightDual Y := ⟨Y'⟩
  let m : Y' ⟶ X' := rightAdjointMate f
  have h1 : η_ Y Y' ≫ Y ◁ m = η_ X X' ≫ f ▷ X' := coevaluation_comp_rightAdjointMate f
  have h2 : m ▷ X ≫ ε_ X X' = Y' ◁ f ≫ ε_ Y Y' := rightAdjointMate_comp_evaluation f
  unfold pairTr
  rw [comp_whiskerRight, comp_whiskerRight, Category.assoc, Category.assoc, ← reassoc_of% h1,
    whisker_exchange_assoc, BraidedCategory.braiding_naturality_right_assoc, h2,
    ← BraidedCategory.braiding_naturality_left_assoc f]

/-- The trace does not depend on the chosen dual. -/
theorem pairTr_indep {X : C} (X' X'' : C) [ExactPairing X X'] [ExactPairing X X'']
    (f : X ⟶ X) : pairTr X X' f = pairTr X X'' f := by
  simpa using pairTr_comp_comm X' X'' f (𝟙 X)

theorem pairTr_add [Preadditive C] [MonoidalPreadditive C] {X : C} (X' : C) [ExactPairing X X']
    (f g : X ⟶ X) : pairTr X X' (f + g) = pairTr X X' f + pairTr X X' g := by
  simp [pairTr, MonoidalPreadditive.add_whiskerRight]

/-! ### Comparison with the Karoubi envelope -/

/-- A duality of `C` is a duality of its Karoubi envelope. -/
instance toKaroubiPairing (X X' : C) [ExactPairing X X'] :
    ExactPairing ((toKaroubi C).obj X) ((toKaroubi C).obj X') where
  coevaluation' := ⟨η_ X X', by simp⟩
  evaluation' := ⟨ε_ X X', by simp⟩
  coevaluation_evaluation' := by ext; simp
  evaluation_coevaluation' := by ext; simp

/-- The endomorphism ring of the unit object is unchanged by the Karoubi envelope. -/
def unitEndEquiv [Preadditive C] : End (𝟙_ (Karoubi C)) ≃+* End (𝟙_ C) where
  toFun f := End.of f.asHom.f
  invFun f := End.of ⟨f.asHom, by simp⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl

/-- Traces computed in `Karoubi C` are the traces of `C`. -/
theorem pairTr_toKaroubi_f (X X' : C) [ExactPairing X X'] (f : X ⟶ X) :
    (pairTr ((toKaroubi C).obj X) ((toKaroubi C).obj X') ((toKaroubi C).map f)).f
      = pairTr X X' f := by
  change η_ X X' ≫ (f ⊗ₘ 𝟙 X') ≫ ((𝟙 X ⊗ₘ 𝟙 X') ≫ (β_ X X').hom) ≫ ε_ X X' = _
  simp [pairTr]

omit [BraidedCategory C] in
/-- **A summand of a dualizable object has a dual in the Karoubi envelope.** -/
theorem exists_dual_of_retract {X G : C} (X' : C) [ExactPairing X X'] (i : G ⟶ X) (p : X ⟶ G)
    (h : i ≫ p = 𝟙 G) :
    ∃ G' : Karoubi C, Nonempty (ExactPairing ((toKaroubi C).obj G) G') := by
  let P : Karoubi C := ⟨X, p ≫ i, by rw [Category.assoc, reassoc_of% h]⟩
  haveI : ExactPairing P.X X' := ‹ExactPairing X X'›
  let e : (toKaroubi C).obj G ≅ P :=
    { hom := ⟨i, by simp [P, reassoc_of% h]⟩
      inv := ⟨p, by simp [P, h]⟩
      hom_inv_id := by ext; simpa using h
      inv_hom_id := by ext; simp [P] }
  exact ⟨Karoubi.dualSummand P X', ⟨exactPairingCongrLeft e⟩⟩

variable [Preadditive C] [MonoidalPreadditive C]

/-- **The trace splits over two summands.** `X` is the biproduct of `X₁` and `G` through
`(i₁, p₁)` and `(i₂, p₂)`; the trace on the summand `G` is taken in the Karoubi envelope, with any
dual `G'` there. -/
theorem pairTr_split {X X₁ G : C} (X' X₁' : C) [ExactPairing X X'] [ExactPairing X₁ X₁']
    (G' : Karoubi C) [ExactPairing ((toKaroubi C).obj G) G']
    (i₁ : X₁ ⟶ X) (p₁ : X ⟶ X₁) (i₂ : G ⟶ X) (p₂ : X ⟶ G)
    (hsum : p₁ ≫ i₁ + p₂ ≫ i₂ = 𝟙 X) (f : X ⟶ X) :
    pairTr X X' f = pairTr X₁ X₁' (i₁ ≫ f ≫ p₁)
      + (pairTr ((toKaroubi C).obj G) G' ((toKaroubi C).map (i₂ ≫ f ≫ p₂))).f := by
  have e2 : pairTr X X' (p₂ ≫ i₂ ≫ f)
      = (pairTr ((toKaroubi C).obj G) G' ((toKaroubi C).map (i₂ ≫ f ≫ p₂))).f := by
    rw [← pairTr_toKaroubi_f, Functor.map_comp, pairTr_comp_comm _ G', ← Functor.map_comp,
      Category.assoc]
  calc pairTr X X' f = pairTr X X' (p₁ ≫ i₁ ≫ f + p₂ ≫ i₂ ≫ f) := by
        rw [← Category.assoc, ← Category.assoc, ← Preadditive.add_comp, hsum, Category.id_comp]
    _ = _ := by
        rw [pairTr_add, e2, pairTr_comp_comm X' X₁', Category.assoc]

end MathlibExt.PairingTrace
