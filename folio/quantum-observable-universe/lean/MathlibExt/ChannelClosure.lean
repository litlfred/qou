import MathlibExt.LabelledDiagram
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic

/-!
# The closure of a word through a channel

`C` is a braided monoidal category with a turn. A channel of an object `X` is a pair of morphisms `s : 𝟙 ⟶ X` and
`p : X ⟶ 𝟙`. If `s ≫ p = 𝟙`, then `p ≫ s` is the projector of `X` onto a copy of the unit.

* `closure_channel`: the closure of `f ≫ p ≫ s` is the scalar `s ≫ f ≫ p`. If `s ≫ p = 𝟙` and the word preserves the
  channel, this is the scalar by which it acts. In general it is one diagonal matrix entry of the word: `X` may contain
  several copies of the unit, as for six quarks. Only a dual pair for `X` is used.
* `LabelledDiagram.Colouring.pairing`: if the cup and the cap of each label straighten, so do the nested cups and caps of
  a list of labels.
* `LabelledDiagram.closure_coupon`: the same rule for the closure of a word on labelled strands.

Reference: V. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Chapter I.
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory ExactPairing

universe v u w w'

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] [BalancedCategory C]

omit [BraidedCategory C] [BalancedCategory C] in
/-- A cup and a cap around a channel. -/
theorem cup_channel_cap {X D : C} [ExactPairing X D] (s : 𝟙_ C ⟶ X) (g : X ⟶ 𝟙_ C) :
    η_ X D ≫ g ▷ D ≫ ((λ_ D).hom ≫ (ρ_ D).inv) ≫ D ◁ s ≫ ε_ X D = s ≫ g := by
  calc _ = η_ X D ⊗≫ (g ▷ D) ▷ 𝟙_ C ⊗≫ (𝟙_ C ◁ (D ◁ s ≫ ε_ X D)) ⊗≫ 𝟙 _ := by monoidal
    _ = η_ X D ⊗≫ (g ▷ (D ⊗ 𝟙_ C) ≫ 𝟙_ C ◁ (D ◁ s ≫ ε_ X D)) ⊗≫ 𝟙 _ := by monoidal
    _ = η_ X D ⊗≫ (X ◁ (D ◁ s ≫ ε_ X D) ≫ g ▷ 𝟙_ C) ⊗≫ 𝟙 _ := by rw [whisker_exchange]
    _ = 𝟙 _ ⊗≫ (η_ X D ▷ 𝟙_ C ≫ (X ⊗ D) ◁ s) ⊗≫ X ◁ ε_ X D ⊗≫ g ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ (𝟙_ C ◁ s ≫ η_ X D ▷ X) ⊗≫ X ◁ ε_ X D ⊗≫ g ⊗≫ 𝟙 _ := by rw [whisker_exchange]
    _ = s ⊗≫ (η_ X D ▷ X ⊗≫ X ◁ ε_ X D) ⊗≫ g ⊗≫ 𝟙 _ := by monoidal
    _ = s ≫ g := by rw [evaluation_coevaluation'']; monoidal

/-- **The closure of a word through a channel is the scalar of the word on that channel.** -/
theorem closure_channel {X D : C} [ExactPairing X D] (f : X ⟶ X) (s : 𝟙_ C ⟶ X) (p : X ⟶ 𝟙_ C) :
    η_ X D ≫ ((((f ≫ p ≫ s) ≫ BalancedCategory.twist X) ▷ D) ≫ (β_ X D).hom) ≫ ε_ X D = s ≫ f ≫ p := by
  have h₁ : s ≫ BalancedCategory.twist X = s := by
    rw [← BalancedCategory.twist_naturality, BalancedCategory.twist_unit, Category.id_comp]
  have h₂ : s ▷ D ≫ (β_ X D).hom = ((λ_ D).hom ≫ (ρ_ D).inv) ≫ D ◁ s := by
    rw [braiding_naturality_left, braiding_tensorUnit_left]
  have h₃ : (((f ≫ p ≫ s) ≫ BalancedCategory.twist X) ▷ D) ≫ (β_ X D).hom =
      (f ≫ p) ▷ D ≫ ((λ_ D).hom ≫ (ρ_ D).inv) ≫ D ◁ s := by
    rw [Category.assoc, Category.assoc, h₁, ← Category.assoc, comp_whiskerRight, Category.assoc, h₂]
  rw [h₃, ← cup_channel_cap (D := D) s (f ≫ p)]
  simp only [Category.assoc]

namespace LabelledDiagram

variable {I : Type w} {J : Ends I → Ends I → Type w'} {S : Strands I C}

/-- The cup and the cap of each label straighten. -/
structure Colouring.Straight {C : Type u} [Category.{v} C] [MonoidalCategory C] {S : Strands I C}
    (c : Colouring J S) : Prop where
  cap_cup : ∀ i, S.V' i ◁ c.cup i ≫ (α_ _ _ _).inv ≫ c.cap i ▷ S.V' i = (ρ_ _).hom ≫ (λ_ _).inv
  cup_cap : ∀ i, c.cup i ▷ S.V i ≫ (α_ _ _ _).hom ≫ S.V i ◁ c.cap i = (λ_ _).hom ≫ (ρ_ _).inv

/-- The dual pair of a label. -/
@[reducible] def Colouring.pair {C : Type u} [Category.{v} C] [MonoidalCategory C] {S : Strands I C}
    {c : Colouring J S} (h : c.Straight) (i : I) : ExactPairing (S.V i) (S.V' i) where
  coevaluation' := c.cup i
  evaluation' := c.cap i
  coevaluation_evaluation' := h.cap_cup i
  evaluation_coevaluation' := h.cup_cap i

/-- **The nested cups and caps of a list of labels are a dual pair.** -/
@[reducible] def Colouring.pairing {C : Type u} [Category.{v} C] [MonoidalCategory C] {S : Strands I C}
    {c : Colouring J S} (h : c.Straight) : ∀ L : List I, ExactPairing (obj S (strands L)) (obj S (costrands L))
  | [] => exactPairingUnit
  | i :: L => @ExactPairing.tensor C _ _ (S.V i) (obj S (strands L)) (S.V' i) (obj S (costrands L)) (Colouring.pair h i)
      (Colouring.pairing h L)

theorem eval_cups (c : Colouring J S) (h : c.Straight) : ∀ L : List I,
    (Diagram.cups L : Diagram J _ _).eval c = (Colouring.pairing h L).coevaluation'
  | [] => unitors_inv_equal
  | i :: L => by
    change (c.cup i ≫ S.V i ◁ ((λ_ (S.V' i)).inv ≫ ((Diagram.cups L : Diagram J _ _).eval c ▷ S.V' i ≫
      (α_ (obj S (strands L)) (obj S (costrands L)) (S.V' i)).hom))) ≫ (α_ _ _ _).inv = _
    rw [eval_cups c h L]
    change _ = c.cup i ⊗≫ (S.V i ◁ (Colouring.pairing h L).coevaluation') ▷ S.V' i ⊗≫ 𝟙 _
    monoidal

theorem eval_caps (c : Colouring J S) (h : c.Straight) : ∀ L : List I,
    (Diagram.caps L : Diagram J _ _).eval c = (Colouring.pairing h L).evaluation'
  | [] => unitors_equal
  | i :: L => by
    change ((α_ _ _ _).hom ≫ obj S (costrands L) ◁ (((α_ (S.V' i) (S.V i) (obj S (strands L))).inv ≫
      c.cap i ▷ obj S (strands L)) ≫ (λ_ _).hom)) ≫ (Diagram.caps L : Diagram J _ _).eval c = _
    rw [eval_caps c h L]
    change _ = 𝟙 _ ⊗≫ obj S (costrands L) ◁ (c.cap i ▷ obj S (strands L)) ⊗≫ (Colouring.pairing h L).evaluation'
    monoidal

/-- **The closure of a word with a channel inserted is the scalar of the word on that channel.** -/
theorem closure_coupon (c : Colouring J S) (h : c.Straight) {L : List I} (f : Diagram J (strands L) (strands L))
    (j : J (strands L) (strands L)) (s : 𝟙_ C ⟶ obj S (strands L)) (p : obj S (strands L) ⟶ 𝟙_ C)
    (hj : c.coupon j = p ≫ s) : (f.comp (.coupon j)).closure.eval c = s ≫ f.eval c ≫ p := by
  let _ := Colouring.pairing h L
  change (Diagram.cups L : Diagram J _ _).eval c ≫ ((((f.eval c ≫ c.coupon j) ≫ BalancedCategory.twist _) ▷ _) ≫
    (β_ _ _).hom) ≫ (Diagram.caps L : Diagram J _ _).eval c = _
  rw [hj, eval_cups c h, eval_caps c h]
  exact closure_channel (D := obj S (costrands L)) (f.eval c) s p

end LabelledDiagram

end MathlibExt
