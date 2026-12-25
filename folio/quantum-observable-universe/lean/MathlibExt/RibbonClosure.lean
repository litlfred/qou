/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import MathlibExt.Ribbon
import MathlibExt.RigidTensorDual
import MathlibExt.RightDualIsoUnique
import BraidKnotOctonion.BraidedSlide

/-!
# QOU.MathlibExt.RibbonClosure — closing the ribbon condition under tensor and retract

Generic monoidal facts used to build a ribbon structure on a category whose objects are all
retracts of tensor powers of one self-dual object (the idempotent-completed glued
Temperley–Lieb category, `HeckeTemperleyLieb/TLGluedRibbon.lean`).

## Main declarations

* `retractExactPairing` — if `P` is a retract of `W` (`i ≫ r = 𝟙`), `P'` a retract of `W'`, and
  the two idempotents `r ≫ i`, `s ≫ j` are mates for `ExactPairing W W'`, then `P` and `P'` form an
  exact pairing, with `η = η_W ≫ (r ⊗ s)` and `ε = (j ⊗ i) ≫ ε_W`.
* `RibbonPairing X X'` — the condition `θ_{X'} ▷ X ≫ ε = X' ◁ θ_X ≫ ε` for an exact pairing in a
  balanced category (Kassel, *Quantum Groups*, XIV.3; Turaev, *Quantum invariants*, I.1.4).
* `ribbonPairing_tensor` — the condition is closed under `tensorExactPairing`, using
  `θ_{X⊗Y} = β β (θ ⊗ θ)` and the monodromy-slide identity `monodromy_tensorEval`.
* `ribbonPairing_retract` — and under `retractExactPairing`, by naturality of the twist.
* `twist_rightDual_of_ribbonPairing` — in a right rigid balanced category, the ribbon condition on
  `ExactPairing X Xᘁ` is exactly `θ_{Xᘁ} = (θ_X)ᘁ`, the `RibbonCategory.twist_dual` field.

Sorry-free; imports Mathlib and repo `MathlibExt` modules only.

-- Ref: [kassel1995] Kassel, Quantum Groups, GTM 155, Springer 1995, Ch. XIV
-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, Ch. I
-/

namespace MathlibExt
open CategoryTheory MonoidalCategory
variable {C : Type*} [Category C] [MonoidalCategory C]

noncomputable def retractExactPairing {P P' W W' : C} [ExactPairing W W']
    (i : P ⟶ W) (r : W ⟶ P) (j : P' ⟶ W') (s : W' ⟶ P')
    (hir : i ≫ r = 𝟙 P) (hjs : j ≫ s = 𝟙 P')
    (hη : η_ W W' ≫ (r ≫ i) ▷ W' = η_ W W' ≫ W ◁ (s ≫ j))
    (hε : (s ≫ j) ▷ W ≫ ε_ W W' = W' ◁ (r ≫ i) ≫ ε_ W W') :
    ExactPairing P P' where
  coevaluation' := η_ W W' ≫ (r ⊗ₘ s)
  evaluation' := (j ⊗ₘ i) ≫ ε_ W W'
  evaluation_coevaluation' := by
    have hB : s ▷ P ≫ j ▷ P ≫ W' ◁ i ≫ ε_ W W' = W' ◁ i ≫ ε_ W W' := by
      rw [← Category.assoc, ← comp_whiskerRight, ← Category.assoc, ← whisker_exchange,
        Category.assoc, hε, ← Category.assoc, ← MonoidalCategory.whiskerLeft_comp,
        ← Category.assoc, hir, Category.id_comp]
    calc _ = 𝟙 _ ⊗≫ η_ W W' ▷ P ⊗≫ r ▷ (W' ⊗ P) ⊗≫
            P ◁ (s ▷ P ≫ j ▷ P ≫ W' ◁ i ≫ ε_ W W') ⊗≫ 𝟙 _ := by
          simp only [tensorHom_def]; monoidal
      _ = 𝟙 _ ⊗≫ η_ W W' ▷ P ⊗≫ (r ▷ (W' ⊗ P) ≫ P ◁ (W' ◁ i ≫ ε_ W W')) ⊗≫ 𝟙 _ := by
          rw [hB]; monoidal
      _ = 𝟙 _ ⊗≫ η_ W W' ▷ P ⊗≫ (W ◁ (W' ◁ i ≫ ε_ W W') ≫ r ▷ 𝟙_ C) ⊗≫ 𝟙 _ := by
          rw [← whisker_exchange]
      _ = 𝟙 _ ⊗≫ (η_ W W' ▷ P ≫ (W ⊗ W') ◁ i) ⊗≫ W ◁ ε_ W W' ⊗≫ r ⊗≫ 𝟙 _ := by
          monoidal
      _ = 𝟙 _ ⊗≫ (𝟙_ C ◁ i ≫ η_ W W' ▷ W) ⊗≫ W ◁ ε_ W W' ⊗≫ r ⊗≫ 𝟙 _ := by
          rw [← whisker_exchange]
      _ = 𝟙 _ ⊗≫ i ⊗≫ (η_ W W' ▷ W ⊗≫ W ◁ ε_ W W') ⊗≫ r ⊗≫ 𝟙 _ := by
          monoidal
      _ = 𝟙 _ ⊗≫ (i ≫ r) ⊗≫ 𝟙 _ := by
          rw [ExactPairing.evaluation_coevaluation'']; monoidal
      _ = _ := by rw [hir]; monoidal
  coevaluation_evaluation' := by
    have hB : η_ W W' ≫ W ◁ s ≫ r ▷ P' ≫ i ▷ P' = η_ W W' ≫ W ◁ s := by
      rw [← comp_whiskerRight, whisker_exchange, ← Category.assoc, hη, Category.assoc,
        ← MonoidalCategory.whiskerLeft_comp, Category.assoc, hjs, Category.comp_id]
    calc _ = 𝟙 _ ⊗≫ P' ◁ (η_ W W' ≫ W ◁ s ≫ r ▷ P' ≫ i ▷ P') ⊗≫
            (j ▷ W) ▷ P' ⊗≫ ε_ W W' ▷ P' ⊗≫ 𝟙 _ := by
          simp only [tensorHom_def']; monoidal
      _ = 𝟙 _ ⊗≫ P' ◁ η_ W W' ⊗≫ ((P' ⊗ W) ◁ s ≫ (j ▷ W) ▷ P') ⊗≫ ε_ W W' ▷ P' ⊗≫ 𝟙 _ := by
          rw [hB]; monoidal
      _ = 𝟙 _ ⊗≫ P' ◁ η_ W W' ⊗≫ ((j ▷ W) ▷ W' ≫ (W' ⊗ W) ◁ s) ⊗≫ ε_ W W' ▷ P' ⊗≫ 𝟙 _ := by
          rw [whisker_exchange]
      _ = 𝟙 _ ⊗≫ (P' ◁ η_ W W' ≫ j ▷ (W ⊗ W')) ⊗≫ ((W' ⊗ W) ◁ s ≫ ε_ W W' ▷ P') ⊗≫ 𝟙 _ := by
          monoidal
      _ = 𝟙 _ ⊗≫ (j ▷ 𝟙_ C ≫ W' ◁ η_ W W') ⊗≫ (ε_ W W' ▷ W' ≫ 𝟙_ C ◁ s) ⊗≫ 𝟙 _ := by
          rw [whisker_exchange, whisker_exchange]
      _ = 𝟙 _ ⊗≫ j ⊗≫ (W' ◁ η_ W W' ⊗≫ ε_ W W' ▷ W') ⊗≫ s ⊗≫ 𝟙 _ := by
          monoidal
      _ = 𝟙 _ ⊗≫ (j ≫ s) ⊗≫ 𝟙 _ := by
          rw [ExactPairing.coevaluation_evaluation'']; monoidal
      _ = _ := by rw [hjs]; monoidal


section Braided

variable [BraidedCategory C]
open BraidedCategory

/-- The evaluation of the tensor pairing `X ⊗ Y ⊣ Y' ⊗ X'`, written out. -/
abbrev tensorEval (X X' Y Y' : C) [ExactPairing X X'] [ExactPairing Y Y'] :
    (Y' ⊗ X') ⊗ (X ⊗ Y) ⟶ 𝟙_ C :=
  𝟙 _ ⊗≫ Y' ◁ ε_ X X' ▷ Y ⊗≫ ε_ Y Y'

/-- **Exchanging the nesting of two caps.**  Crossing the outer legs over and the inner legs under
turns the cap with the `X`-pair inside into the cap with the `Y`-pair inside. -/
theorem tensorEval_swap (X X' Y Y' : C) [ExactPairing X X'] [ExactPairing Y Y'] :
    (β_ Y' X').hom ▷ (X ⊗ Y) ≫ (X' ⊗ Y') ◁ (β_ Y X).inv ≫ tensorEval Y Y' X X' =
      tensorEval X X' Y Y' := by
  have h1 := QOU.MathlibExt.braiding_slide_cap_right (W := Y') (A := X') (B := X) (ε_ X X')
  have h2 := QOU.MathlibExt.braiding_slide_cap_left (W := X) (A := Y') (B := Y) (ε_ Y Y')
  have hL : 𝟙 (Y' ⊗ X ⊗ Y) ⊗≫ Y' ◁ (β_ Y X).inv ⊗≫ ε_ Y Y' ▷ X ⊗≫ 𝟙 X =
      𝟙 _ ⊗≫ (β_ Y' X).hom ▷ Y ⊗≫ X ◁ ε_ Y Y' ⊗≫ 𝟙 X := by
    calc _ = 𝟙 (Y' ⊗ X ⊗ Y) ⊗≫ Y' ◁ (β_ Y X).inv ⊗≫
            (𝟙 ((Y' ⊗ Y) ⊗ X) ⊗≫ ε_ Y Y' ▷ X ⊗≫ 𝟙 X) := by monoidal
      _ = 𝟙 (Y' ⊗ X ⊗ Y) ⊗≫ Y' ◁ (β_ Y X).inv ⊗≫
            (𝟙 ((Y' ⊗ Y) ⊗ X) ⊗≫ Y' ◁ (β_ Y X).hom ⊗≫ (β_ Y' X).hom ▷ Y ⊗≫ X ◁ ε_ Y Y'
              ⊗≫ 𝟙 X) := by rw [h2]
      _ = 𝟙 (Y' ⊗ X ⊗ Y) ⊗≫ Y' ◁ ((β_ Y X).inv ≫ (β_ Y X).hom) ⊗≫ (β_ Y' X).hom ▷ Y
            ⊗≫ X ◁ ε_ Y Y' ⊗≫ 𝟙 X := by monoidal
      _ = _ := by rw [Iso.inv_hom_id]; monoidal
  calc _ = 𝟙 _ ⊗≫ (β_ Y' X').hom ▷ X ▷ Y ⊗≫
          X' ◁ (𝟙 (Y' ⊗ X ⊗ Y) ⊗≫ Y' ◁ (β_ Y X).inv ⊗≫ ε_ Y Y' ▷ X ⊗≫ 𝟙 X) ⊗≫ ε_ X X' := by
        monoidal
    _ = 𝟙 _ ⊗≫ (β_ Y' X').hom ▷ X ▷ Y ⊗≫ X' ◁ (β_ Y' X).hom ▷ Y ⊗≫
          ((X' ⊗ X) ◁ ε_ Y Y' ≫ ε_ X X' ▷ 𝟙_ C) ⊗≫ 𝟙 _ := by
        rw [hL]; monoidal
    _ = 𝟙 _ ⊗≫ (β_ Y' X').hom ▷ X ▷ Y ⊗≫ X' ◁ (β_ Y' X).hom ▷ Y ⊗≫
          (ε_ X X' ▷ (Y' ⊗ Y) ≫ 𝟙_ C ◁ ε_ Y Y') ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]
    _ = 𝟙 _ ⊗≫ (𝟙 ((Y' ⊗ X') ⊗ X) ⊗≫ (β_ Y' X').hom ▷ X ⊗≫ X' ◁ (β_ Y' X).hom ⊗≫
          ε_ X X' ▷ Y' ⊗≫ 𝟙 Y') ▷ Y ⊗≫ ε_ Y Y' := by monoidal
    _ = _ := by rw [h1]; monoidal

/-- **The monodromy slides through a cap.**  On the evaluation of the tensor pairing, the double
braiding of the dual legs equals the double braiding of the primal legs. -/
theorem monodromy_tensorEval (X X' Y Y' : C) [ExactPairing X X'] [ExactPairing Y Y'] :
    ((β_ Y' X').hom ≫ (β_ X' Y').hom) ▷ (X ⊗ Y) ≫ tensorEval X X' Y Y' =
      (Y' ⊗ X') ◁ ((β_ X Y).hom ≫ (β_ Y X).hom) ≫ tensorEval X X' Y Y' := by
  have E1 : (β_ X' Y').hom ▷ (X ⊗ Y) ≫ tensorEval X X' Y Y' =
      (X' ⊗ Y') ◁ (β_ X Y).hom ≫ tensorEval Y Y' X X' := by
    rw [← tensorEval_swap Y Y' X X', ← Category.assoc ((X' ⊗ Y') ◁ (β_ X Y).hom),
      whisker_exchange, Category.assoc, ← Category.assoc ((Y' ⊗ X') ◁ (β_ X Y).hom),
      ← MonoidalCategory.whiskerLeft_comp, Iso.hom_inv_id, MonoidalCategory.whiskerLeft_id,
      Category.id_comp]
  have E2 : (β_ Y' X').hom ▷ (Y ⊗ X) ≫ tensorEval Y Y' X X' =
      (Y' ⊗ X') ◁ (β_ Y X).hom ≫ tensorEval X X' Y Y' := by
    rw [← tensorEval_swap X X' Y Y', ← Category.assoc ((Y' ⊗ X') ◁ (β_ Y X).hom),
      whisker_exchange, Category.assoc, ← Category.assoc ((X' ⊗ Y') ◁ (β_ Y X).hom),
      ← MonoidalCategory.whiskerLeft_comp, Iso.hom_inv_id, MonoidalCategory.whiskerLeft_id,
      Category.id_comp]
  rw [comp_whiskerRight, Category.assoc, E1, ← Category.assoc, ← whisker_exchange,
    Category.assoc, E2, ← Category.assoc, ← MonoidalCategory.whiskerLeft_comp]

section Balanced

variable [BalancedCategory C]
open BraidedCategory BalancedCategory

/-- **Ribbon compatibility of an exact pairing** `X ⊣ X'`: the twist of `X'` and the twist of `X`
agree on the evaluation.  For the canonical right dual this is the ribbon axiom
`θ_{Xᘁ} = (θ_X)ᘁ` (`twist_rightDual_of_ribbonPairing`). -/
def RibbonPairing (X X' : C) [ExactPairing X X'] : Prop :=
  twist X' ▷ X ≫ ε_ X X' = X' ◁ twist X ≫ ε_ X X'

omit [BalancedCategory C] in
/-- **A tensor of endomorphisms commutes with the monodromy** (braiding naturality twice). -/
theorem tensorHom_comp_monodromy {X Y : C} (f : X ⟶ X) (g : Y ⟶ Y) :
    (f ⊗ₘ g) ≫ (β_ X Y).hom ≫ (β_ Y X).hom = (β_ X Y).hom ≫ (β_ Y X).hom ≫ (f ⊗ₘ g) := by
  rw [← Category.assoc, BraidedCategory.braiding_naturality, Category.assoc,
    BraidedCategory.braiding_naturality]

/-- The twists of the two factors pass through the tensor cap one leg at a time. -/
theorem twists_tensorEval {X X' Y Y' : C} [ExactPairing X X'] [ExactPairing Y Y']
    (hX : RibbonPairing X X') (hY : RibbonPairing Y Y') :
    (twist Y' ⊗ₘ twist X') ▷ (X ⊗ Y) ≫ tensorEval X X' Y Y' =
      (Y' ⊗ X') ◁ (twist X ⊗ₘ twist Y) ≫ tensorEval X X' Y Y' := by
  unfold RibbonPairing at hX hY
  calc _ = 𝟙 _ ⊗≫ (twist Y' ▷ (X' ⊗ X) ≫ Y' ◁ (twist X' ▷ X ≫ ε_ X X')) ▷ Y
          ⊗≫ ε_ Y Y' := by
        simp only [tensorHom_def]; monoidal
    _ = 𝟙 _ ⊗≫ (Y' ◁ (X' ◁ twist X ≫ ε_ X X') ≫ twist Y' ▷ 𝟙_ C) ▷ Y ⊗≫ ε_ Y Y' := by
        rw [hX, ← whisker_exchange]
    _ = 𝟙 _ ⊗≫ Y' ◁ X' ◁ twist X ▷ Y ⊗≫ Y' ◁ ε_ X X' ▷ Y ⊗≫ (twist Y' ▷ Y ≫ ε_ Y Y') := by
        monoidal
    _ = 𝟙 _ ⊗≫ Y' ◁ X' ◁ twist X ▷ Y ⊗≫ Y' ◁ (ε_ X X' ▷ Y ≫ 𝟙_ C ◁ twist Y) ⊗≫
          ε_ Y Y' := by
        rw [hY]; monoidal
    _ = 𝟙 _ ⊗≫ Y' ◁ X' ◁ twist X ▷ Y ⊗≫ Y' ◁ ((X' ⊗ X) ◁ twist Y ≫ ε_ X X' ▷ Y) ⊗≫
          ε_ Y Y' := by
        rw [← whisker_exchange]
    _ = _ := by simp only [tensorHom_def]; monoidal

/-- **Ribbon compatibility passes to tensor products.**  The balancing axiom contributes a
monodromy on each side, and the monodromy slides through the tensor cap
(`monodromy_tensorEval`). -/
theorem ribbonPairing_tensor {X X' Y Y' : C} [ExactPairing X X'] [ExactPairing Y Y']
    (hX : RibbonPairing X X') (hY : RibbonPairing Y Y') :
    letI := tensorExactPairing X X' Y Y'
    RibbonPairing (X ⊗ Y) (Y' ⊗ X') := by
  letI := tensorExactPairing X X' Y Y'
  show twist (Y' ⊗ X') ▷ (X ⊗ Y) ≫ tensorEval X X' Y Y' =
    (Y' ⊗ X') ◁ twist (X ⊗ Y) ≫ tensorEval X X' Y Y'
  rw [twist_tensor, twist_tensor, comp_whiskerRight, comp_whiskerRight, Category.assoc,
    Category.assoc, twists_tensorEval hX hY, ← Category.assoc ((β_ X' Y').hom ▷ (X ⊗ Y)),
    ← whisker_exchange, Category.assoc, ← Category.assoc ((β_ Y' X').hom ▷ (X ⊗ Y)),
    ← whisker_exchange, Category.assoc, ← Category.assoc ((β_ Y' X').hom ▷ (X ⊗ Y)),
    ← comp_whiskerRight, monodromy_tensorEval]
  simp only [← Category.assoc, ← MonoidalCategory.whiskerLeft_comp]
  simp only [Category.assoc, tensorHom_comp_monodromy]

/-- **Ribbon compatibility passes to retracts** (`retractExactPairing`), by naturality of the
twist alone. -/
theorem ribbonPairing_retract {P P' W W' : C} [ExactPairing W W']
    (i : P ⟶ W) (r : W ⟶ P) (j : P' ⟶ W') (s : W' ⟶ P')
    (hir : i ≫ r = 𝟙 P) (hjs : j ≫ s = 𝟙 P')
    (hη : η_ W W' ≫ (r ≫ i) ▷ W' = η_ W W' ≫ W ◁ (s ≫ j))
    (hε : (s ≫ j) ▷ W ≫ ε_ W W' = W' ◁ (r ≫ i) ≫ ε_ W W')
    (hW : RibbonPairing W W') :
    letI := retractExactPairing i r j s hir hjs hη hε
    RibbonPairing P P' := by
  letI := retractExactPairing i r j s hir hjs hη hε
  unfold RibbonPairing at hW
  show twist P' ▷ P ≫ (j ⊗ₘ i) ≫ ε_ W W' = P' ◁ twist P ≫ (j ⊗ₘ i) ≫ ε_ W W'
  rw [tensorHom_def]
  have ha : twist P' ▷ P ≫ j ▷ P = j ▷ P ≫ twist W' ▷ P := by
    rw [← comp_whiskerRight, twist_naturality, comp_whiskerRight]
  have hb : twist W' ▷ P ≫ W' ◁ i = W' ◁ i ≫ twist W' ▷ W := (whisker_exchange _ _).symm
  have hc : W' ◁ i ≫ W' ◁ twist W = W' ◁ twist P ≫ W' ◁ i := by
    rw [← MonoidalCategory.whiskerLeft_comp, ← twist_naturality,
      MonoidalCategory.whiskerLeft_comp]
  have hd : P' ◁ twist P ≫ j ▷ P = j ▷ P ≫ W' ◁ twist P := whisker_exchange _ _
  calc _ = j ▷ P ≫ (twist W' ▷ P ≫ W' ◁ i) ≫ ε_ W W' := by
        simp only [Category.assoc]; rw [reassoc_of% ha]
    _ = j ▷ P ≫ W' ◁ i ≫ (twist W' ▷ W ≫ ε_ W W') := by simp only [Category.assoc]; rw [reassoc_of% hb]
    _ = j ▷ P ≫ (W' ◁ i ≫ W' ◁ twist W) ≫ ε_ W W' := by simp only [Category.assoc]; rw [hW]
    _ = (j ▷ P ≫ W' ◁ twist P) ≫ W' ◁ i ≫ ε_ W W' := by simp only [Category.assoc]; rw [reassoc_of% hc]
    _ = _ := by simp only [Category.assoc]; rw [reassoc_of% hd]

/-- **Ribbon compatibility of the canonical right dual is the ribbon axiom.** -/
theorem twist_rightDual_of_ribbonPairing [RightRigidCategory C] (X : C)
    (h : RibbonPairing X Xᘁ) : twist Xᘁ = (twist X)ᘁ :=
  whiskerRight_evaluation_injective (X := Xᘁ) (Y := Xᘁ) (Y' := X)
    (by simp only [rightAdjointMate_comp_evaluation]; exact h)

end Balanced

end Braided

end MathlibExt
