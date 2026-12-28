/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.CategoricalPairing
import MathlibExt.InternalEndFrobenius

set_option autoImplicit false

/-!
# A wave and its conjugate: the triangle behind sending and receiving

A process `Q` on `Y` opens from the vacuum as the pair `name Yᘁ Q : 𝟙 ⟶ Y ⊗ Yᘁ`, a strand that
carries `Q` and its dual strand.

* `triangle_statement`: `Q` on the strand and its dual `Qᘁ` on the dual strand are the same pair,
  and the same holds for the cap; a turn on one leg is a turn on the other; the pair as a whole does
  not turn; an object that meets both legs meets nothing; and an object that has come between the
  legs sees, around the dual leg, the reverse of a meeting with the strand.
* `joining_statement`: a pair whose dual leg is capped against a strand is the process on a plain
  strand; two pairs joined end to end carry the composite; a pair closed beside a strand without a
  meeting is a number; closed after one meeting it is the pairing; and closing the other pair in its
  place gives the same number.
-/

namespace MathlibExt.PhotonWaveTriangle

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory Limits
open RibbonTrace CategoricalTime CategoricalPairing InternalEndFrobenius

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]

/-- **The triangle**: the process on the strand is the dual process on the dual strand. -/
theorem name_eq_dual_leg {Y : C} (Q : Y ⟶ Y) : name Yᘁ Q = η_ Y Yᘁ ≫ Y ◁ Qᘁ :=
  (coevaluation_comp_rightAdjointMate Q).symm

/-- **The mirror triangle**, for the cap. -/
theorem cap_eq_dual_leg {Y : C} (Q : Y ⟶ Y) : Qᘁ ▷ Y ≫ ε_ Y Yᘁ = Yᘁ ◁ Q ≫ ε_ Y Yᘁ :=
  rightAdjointMate_comp_evaluation Q

/-- A process added on the strand can be added on the dual strand. -/
theorem name_leg {Y : C} (Q f : Y ⟶ Y) (h : f ≫ Q = Q ≫ f) :
    name Yᘁ Q ≫ f ▷ Yᘁ = name Yᘁ Q ≫ Y ◁ fᘁ := by
  have h1 : name Yᘁ Q ≫ f ▷ Yᘁ = (η_ Y Yᘁ ≫ f ▷ Yᘁ) ≫ Q ▷ Yᘁ := by
    rw [name, Category.assoc, Category.assoc, ← comp_whiskerRight, ← comp_whiskerRight, h]
  rw [h1, ← coevaluation_comp_rightAdjointMate, Category.assoc, whisker_exchange, name,
    Category.assoc]

/-- **Cup then cap is a plain strand**: the pair capped against a strand is the process itself. -/
theorem name_zigzag {Y : C} (Q : Y ⟶ Y) :
    name Yᘁ Q ▷ Y ⊗≫ Y ◁ ε_ Y Yᘁ = 𝟙 _ ⊗≫ Q ⊗≫ 𝟙 _ := by
  have h : name Yᘁ Q ▷ Y ⊗≫ Y ◁ ε_ Y Yᘁ = (η_ Y Yᘁ ▷ Y ⊗≫ Y ◁ ε_ Y Yᘁ) ⊗≫ Q ⊗≫ 𝟙 _ := by
    rw [name]
    calc _ = η_ Y Yᘁ ▷ Y ⊗≫ (Q ▷ (Yᘁ ⊗ Y) ≫ Y ◁ ε_ Y Yᘁ) := by monoidal
      _ = η_ Y Yᘁ ▷ Y ⊗≫ (Y ◁ ε_ Y Yᘁ ≫ Q ▷ 𝟙_ C) := by rw [whisker_exchange]
      _ = _ := by monoidal
  rw [h, ExactPairing.evaluation_coevaluation'']
  monoidal

variable [BraidedCategory C]

/-- **An object that meets both legs meets nothing.** -/
theorem meeting_both_legs (X : C) {Y : C} (w : 𝟙_ C ⟶ Y ⊗ Yᘁ) :
    X ◁ w ≫ meeting X (Y ⊗ Yᘁ) = X ◁ w := by
  have h := meeting_naturality (𝟙 X) w
  rw [id_tensorHom, meeting_vacuum, Category.id_comp] at h
  exact h

/-- `X` comes between the two legs of the pair `w` by one exchange with the strand. -/
def between (X : C) {Y : C} (w : 𝟙_ C ⟶ Y ⊗ Yᘁ) : X ⟶ Y ⊗ X ⊗ Yᘁ :=
  𝟙 X ⊗≫ X ◁ w ⊗≫ (β_ X Y).hom ▷ Yᘁ ⊗≫ 𝟙 _

/-- **Around the dual leg the meeting is reversed.** -/
theorem meeting_dual_leg (X : C) {Y : C} (w : 𝟙_ C ⟶ Y ⊗ Yᘁ) :
    between X w ≫ Y ◁ meeting X Yᘁ
      = between X w ⊗≫ ((β_ X Y).inv ≫ (β_ Y X).inv) ▷ Yᘁ ⊗≫ 𝟙 _ := by
  have h : 𝟙 X ⊗≫ X ◁ w ⊗≫ ((β_ X Y).hom ▷ Yᘁ ⊗≫ Y ◁ meeting X Yᘁ ⊗≫ (β_ Y X).hom ▷ Yᘁ) ⊗≫ 𝟙 _
      = 𝟙 X ⊗≫ X ◁ w ⊗≫ 𝟙 (X ⊗ Y ⊗ Yᘁ) := by
    calc _ = 𝟙 X ⊗≫ (X ◁ w ≫ meeting X (Y ⊗ Yᘁ)) ⊗≫ 𝟙 (X ⊗ Y ⊗ Yᘁ) := by
          simp only [meeting, braiding_tensor_right_hom, braiding_tensor_left_hom, monoidalComp]
          simp
      _ = _ := by rw [meeting_both_legs]
  calc between X w ≫ Y ◁ meeting X Yᘁ
      = 𝟙 X ⊗≫ X ◁ w ⊗≫ (β_ X Y).hom ▷ Yᘁ ⊗≫ Y ◁ meeting X Yᘁ ⊗≫
          ((β_ Y X).hom ≫ (β_ Y X).inv) ▷ Yᘁ ⊗≫ 𝟙 _ := by
        rw [Iso.hom_inv_id, between]; monoidal
    _ = (𝟙 X ⊗≫ X ◁ w ⊗≫ ((β_ X Y).hom ▷ Yᘁ ⊗≫ Y ◁ meeting X Yᘁ ⊗≫ (β_ Y X).hom ▷ Yᘁ) ⊗≫
          𝟙 (X ⊗ Y ⊗ Yᘁ)) ⊗≫ (β_ Y X).inv ▷ Yᘁ ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 X ⊗≫ X ◁ w ⊗≫ (((β_ X Y).hom ≫ (β_ X Y).inv) ≫ (β_ Y X).inv) ▷ Yᘁ ⊗≫ 𝟙 _ := by
        rw [h, Iso.hom_inv_id, Category.id_comp]; monoidal
    _ = _ := by rw [between]; monoidal

variable [RibbonCategory C]

/-- **One wave, seen from two sides** (`prop:photon-wave-triangle`). -/
theorem triangle_statement {Y : C} (Q : Y ⟶ Y) :
    (name Yᘁ Q = η_ Y Yᘁ ≫ Y ◁ Qᘁ ∧ Qᘁ ▷ Y ≫ ε_ Y Yᘁ = Yᘁ ◁ Q ≫ ε_ Y Yᘁ) ∧
    (name Yᘁ Q ≫ twist Y ▷ Yᘁ = name Yᘁ Q ≫ Y ◁ twist Yᘁ ∧
      name Yᘁ Q ≫ twist (Y ⊗ Yᘁ) = name Yᘁ Q) ∧
    (∀ X : C, X ◁ name Yᘁ Q ≫ meeting X (Y ⊗ Yᘁ) = X ◁ name Yᘁ Q) ∧
    ∀ X : C, between X (name Yᘁ Q) ≫ Y ◁ meeting X Yᘁ
      = between X (name Yᘁ Q) ⊗≫ ((β_ X Y).inv ≫ (β_ Y X).inv) ▷ Yᘁ ⊗≫ 𝟙 _ := by
  refine ⟨⟨name_eq_dual_leg Q, cap_eq_dual_leg Q⟩, ⟨?_, ?_⟩, fun X => meeting_both_legs X _,
    fun X => meeting_dual_leg X _⟩
  · rw [RibbonCategory.twist_dual, name_leg Q _ (twist_naturality Q)]
  · rw [← twist_naturality, twist_unit, Category.id_comp]

/-- A pair closed beside a strand, with no meeting, is a number. -/
theorem along_id {X Y : C} (R : X ⟶ X) (Q : Y ⟶ Y) :
    along (𝟙 (X ⊗ Y)) R Q = 𝟙 X ⊗≫ X ◁ trR Q ⊗≫ R := by
  rw [along_eq_comp, along, ptrR, trR, rcap]
  simp only [Category.id_comp, id_tensorHom]
  monoidal

variable [Preadditive C]

/-- The pairing starts from the pair of the closed process. -/
theorem pairing_from_pair {X Y : C} (b : BinaryBicone (X ⊗ Y) (Y ⊗ X)) (R : X ⟶ X) (Q : Y ⟶ Y) :
    diracPairing b R Q = 𝟙 X ⊗≫ X ◁ name Yᘁ Q ⊗≫ (meeting X Y ≫ R ▷ Y) ▷ Yᘁ ⊗≫
      X ◁ (twist Y ▷ Yᘁ ≫ rcap Y) ⊗≫ 𝟙 X := by
  have hm : meeting X Y ≫ X ◁ Q = X ◁ Q ≫ meeting X Y := by
    simpa using (meeting_naturality (𝟙 X) Q).symm
  rw [(pairing_forms b R Q).2.1.2, reassoc_of% hm, ptrR, name]
  monoidal

/-- **Joining two pairs** (`prop:photon-triangles-joined`). -/
theorem joining_statement {X Y : C} (b : BinaryBicone (X ⊗ Y) (Y ⊗ X))
    (b' : BinaryBicone (Y ⊗ X) (X ⊗ Y)) (R : X ⟶ X) (Q : Y ⟶ Y) :
    (name Yᘁ Q ▷ Y ⊗≫ Y ◁ ε_ Y Yᘁ = 𝟙 _ ⊗≫ Q ⊗≫ 𝟙 _ ∧
      ∀ Q' : Y ⟶ Y, (λ_ (𝟙_ C)).inv ≫ (name Yᘁ Q' ⊗ₘ name Yᘁ Q) ≫ mul Y Yᘁ
      = name Yᘁ (Q ≫ Q')) ∧
    along (𝟙 (X ⊗ Y)) R Q = 𝟙 X ⊗≫ X ◁ trR Q ⊗≫ R ∧
    (diracPairing b R Q = 𝟙 X ⊗≫ X ◁ name Yᘁ Q ⊗≫ (meeting X Y ≫ R ▷ Y) ▷ Yᘁ ⊗≫
        X ◁ (twist Y ▷ Yᘁ ≫ rcap Y) ⊗≫ 𝟙 X ∧
      diracPairing b' Q R = 𝟙 Y ⊗≫ Y ◁ name Xᘁ R ⊗≫ (meeting Y X ≫ Q ▷ X) ▷ Xᘁ ⊗≫
        Y ◁ (twist X ▷ Xᘁ ≫ rcap X) ⊗≫ 𝟙 Y) ∧
    trR (diracPairing b' Q R) = trR (diracPairing b R Q) :=
  ⟨⟨name_zigzag Q, fun Q' => name_mul Yᘁ Q' Q⟩, along_id R Q, ⟨pairing_from_pair b R Q, pairing_from_pair b' Q R⟩,
    (pairing_forms b R Q).2.2.2.2.2 b'⟩

end MathlibExt.PhotonWaveTriangle
