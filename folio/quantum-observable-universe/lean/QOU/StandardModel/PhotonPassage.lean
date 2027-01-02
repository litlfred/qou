import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

set_option autoImplicit false

/-!
# A particle passing a pair

`C` is a braided monoidal category. A particle `X` passes the two members `Y`, `Z` of a pair one
after the other. Each passage uses the braiding or the reversed inverse braiding, so there are four
ways to pass. If the two passages have the same sign, the particle slides off every pair that was
created from the vacuum. If they have opposite signs, what remains is exactly one meeting of the
particle with one member of the pair.
-/

namespace QOU.StandardModel.PhotonPassage

open CategoryTheory MonoidalCategory BraidedCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- `X` passes `Y` by `a`, then `Z` by `b`. -/
def pass {X Y Z : C} (a : X ⊗ Y ⟶ Y ⊗ X) (b : X ⊗ Z ⟶ Z ⊗ X) : X ⊗ (Y ⊗ Z) ⟶ (Y ⊗ Z) ⊗ X :=
  (α_ X Y Z).inv ≫ a ▷ Z ≫ (α_ Y X Z).hom ≫ Y ◁ b ≫ (α_ Y Z X).inv

/-- The pair `u` with `X` on its right, before anything has happened to `X`. -/
def beside {X Y Z : C} (u : 𝟙_ C ⟶ Y ⊗ Z) : X ⟶ (Y ⊗ Z) ⊗ X := (λ_ X).inv ≫ u ▷ X

/-- Create the pair `u` on the right of `X`, then let `X` pass it. -/
def crossPair {X Y Z : C} (u : 𝟙_ C ⟶ Y ⊗ Z) (a : X ⊗ Y ⟶ Y ⊗ X) (b : X ⊗ Z ⟶ Z ⊗ X) :
    X ⟶ (Y ⊗ Z) ⊗ X := (ρ_ X).inv ≫ X ◁ u ≫ pass a b

/-- An operator on `Z` and `X`, placed beside `Y`. -/
def onSecond (Y : C) {Z X : C} (m : Z ⊗ X ⟶ Z ⊗ X) : (Y ⊗ Z) ⊗ X ⟶ (Y ⊗ Z) ⊗ X :=
  (α_ Y Z X).hom ≫ Y ◁ m ≫ (α_ Y Z X).inv

/-- What `X` does to the second member can be changed after the passage. -/
theorem pass_comp {X Y Z : C} (a : X ⊗ Y ⟶ Y ⊗ X) (b : X ⊗ Z ⟶ Z ⊗ X) (m : Z ⊗ X ⟶ Z ⊗ X) :
    pass a (b ≫ m) = pass a b ≫ onSecond Y m := by
  simp [pass, onSecond]

theorem crossPair_comp {X Y Z : C} (u : 𝟙_ C ⟶ Y ⊗ Z) (a : X ⊗ Y ⟶ Y ⊗ X)
    (b : X ⊗ Z ⟶ Z ⊗ X) (m : Z ⊗ X ⟶ Z ⊗ X) :
    crossPair u a (b ≫ m) = crossPair u a b ≫ onSecond Y m := by
  simp [crossPair, pass_comp]

variable [BraidedCategory C]

/-- One meeting of `Z` and `X`: the block of `D²` on `Z ⊗ X`, for the braiding Dirac operator `D`. -/
def meeting (Z X : C) : Z ⊗ X ≅ Z ⊗ X := β_ Z X ≪≫ β_ X Z

/-- Two positive passages are one braiding with the pair. -/
theorem pass_pos (X Y Z : C) :
    pass (β_ X Y).hom (β_ X Z).hom = (β_ X (Y ⊗ Z)).hom := by
  rw [pass, braiding_tensor_right_hom]

/-- Two negative passages are one inverse braiding with the pair. -/
theorem pass_neg (X Y Z : C) :
    pass (β_ Y X).inv (β_ Z X).inv = (β_ (Y ⊗ Z) X).inv := by
  rw [pass, braiding_tensor_left_inv]

/-- **Equal signs do not see the pair.** Whatever pair `u` is created from the vacuum, a particle
that passes both members positively is left as if the pair had been created on its other side. -/
theorem crossPair_pos {X Y Z : C} (u : 𝟙_ C ⟶ Y ⊗ Z) :
    crossPair u (β_ X Y).hom (β_ X Z).hom = beside u := by
  rw [crossPair, pass_pos, braiding_naturality_right, beside, braiding_tensorUnit_right]
  simp

/-- The same with two negative passages. -/
theorem crossPair_neg {X Y Z : C} (u : 𝟙_ C ⟶ Y ⊗ Z) :
    crossPair u (β_ Y X).inv (β_ Z X).inv = beside u := by
  have h : X ◁ u ≫ (β_ (Y ⊗ Z) X).inv = (β_ (𝟙_ C) X).inv ≫ u ▷ X := by
    rw [Iso.comp_inv_eq, Category.assoc, braiding_naturality_left, Iso.inv_hom_id_assoc]
  rw [crossPair, pass_neg, h, beside, braiding_inv_tensorUnit_left]
  simp

/-- **Opposite signs see exactly one meeting.** Positive past `Y` and negative past `Z` leaves one
inverse meeting of `Z` with `X`. -/
theorem crossPair_pos_neg {X Y Z : C} (u : 𝟙_ C ⟶ Y ⊗ Z) :
    crossPair u (β_ X Y).hom (β_ Z X).inv = beside u ≫ onSecond Y (meeting Z X).inv := by
  have h : (β_ Z X).inv = (β_ X Z).hom ≫ (meeting Z X).inv := by simp [meeting]
  rw [h, crossPair_comp, crossPair_pos]

/-- The other mixed passage leaves one meeting. -/
theorem crossPair_neg_pos {X Y Z : C} (u : 𝟙_ C ⟶ Y ⊗ Z) :
    crossPair u (β_ Y X).inv (β_ X Z).hom = beside u ≫ onSecond Y (meeting Z X).hom := by
  have h : (β_ X Z).hom = (β_ Z X).inv ≫ (meeting Z X).hom := by simp [meeting]
  rw [h, crossPair_comp, crossPair_neg]

/-- **When a mixed passage is invisible**: exactly when the meeting does nothing to the created
pair. -/
theorem mixed_blind_iff {X Y Z : C} (u : 𝟙_ C ⟶ Y ⊗ Z) :
    crossPair u (β_ Y X).inv (β_ X Z).hom = beside u ↔
      beside (X := X) u ≫ onSecond Y (meeting Z X).hom = beside u := by
  rw [crossPair_neg_pos]

/-- **The mixed vertex** in `X ⊗ (Y ⊗ Z)`: positive past `Y`, negative past `Z`. For `X = Y = Z` it
is the braid word `σ₀σ₁⁻¹`. -/
def vertex (X Y Z : C) : X ⊗ (Y ⊗ Z) ⟶ (Y ⊗ Z) ⊗ X := pass (β_ X Y).hom (β_ Z X).inv

/-- The mixed vertex is the invisible passage followed by one inverse meeting. -/
theorem vertex_eq (X Y Z : C) :
    vertex X Y Z = (β_ X (Y ⊗ Z)).hom ≫ onSecond Y (meeting Z X).inv := by
  have h : (β_ Z X).inv = (β_ X Z).hom ≫ (meeting Z X).inv := by simp [meeting]
  rw [vertex, h, pass_comp, pass_pos]

/-- Every process on the particle passes through the vertex. -/
theorem vertex_natural {X X' : C} (g : X ⟶ X') (Y Z : C) :
    g ▷ (Y ⊗ Z) ≫ vertex X' Y Z = vertex X Y Z ≫ (Y ⊗ Z) ◁ g := by
  have h : g ▷ Z ≫ (β_ Z X').inv = (β_ Z X).inv ≫ Z ◁ g := by
    rw [Iso.comp_inv_eq, Category.assoc, braiding_naturality_right, Iso.inv_hom_id_assoc]
  simp only [vertex, pass, Category.assoc]
  rw [associator_inv_naturality_left_assoc, ← comp_whiskerRight_assoc, braiding_naturality_left,
    comp_whiskerRight_assoc, associator_naturality_middle_assoc,
    ← whiskerLeft_comp_assoc Y (g ▷ Z), h, whiskerLeft_comp_assoc]
  simp

/-- Every pair of processes on the members of the pair passes through the vertex. -/
theorem vertex_natural_pair (X : C) {Y Y' Z Z' : C} (f : Y ⟶ Y') (g : Z ⟶ Z') :
    X ◁ (f ⊗ₘ g) ≫ vertex X Y' Z' = vertex X Y Z ≫ (f ⊗ₘ g) ▷ X := by
  have h : X ◁ g ≫ (β_ Z' X).inv = (β_ Z X).inv ≫ g ▷ X := by
    rw [Iso.comp_inv_eq, Category.assoc, braiding_naturality_left, Iso.inv_hom_id_assoc]
  have h1 : X ◁ (f ▷ Z) ≫ vertex X Y' Z = vertex X Y Z ≫ f ▷ Z ▷ X := by
    simp only [vertex, pass, Category.assoc]
    rw [associator_inv_naturality_middle_assoc, ← comp_whiskerRight_assoc,
      braiding_naturality_right, comp_whiskerRight_assoc, associator_naturality_left_assoc,
      ← whisker_exchange_assoc]
    simp
  have h2 : X ◁ (Y' ◁ g) ≫ vertex X Y' Z' = vertex X Y' Z ≫ (Y' ◁ g) ▷ X := by
    simp only [vertex, pass, Category.assoc]
    rw [associator_inv_naturality_right_assoc, whisker_exchange_assoc,
      associator_naturality_right_assoc, ← whiskerLeft_comp_assoc Y' (X ◁ g), h,
      whiskerLeft_comp_assoc]
    simp
  rw [tensorHom_def, whiskerLeft_comp, Category.assoc, h2, reassoc_of% h1, comp_whiskerRight]

section Dual

variable [RightRigidCategory C]

/-- **The passage coaction.** `X` creates a pair `Y, Yᘁ` and passes between its members. -/
def coact (Y X : C) : X ⟶ (Y ⊗ Yᘁ) ⊗ X := (ρ_ X).inv ≫ X ◁ η_ Y Yᘁ ≫ vertex X Y Yᘁ

theorem coact_eq (Y X : C) :
    coact Y X = beside (η_ Y Yᘁ) ≫ onSecond Y (meeting Yᘁ X).inv :=
  crossPair_pos_neg (η_ Y Yᘁ)

/-- Every process on `X` is colinear for the passage coaction. -/
theorem coact_natural (Y : C) {X X' : C} (g : X ⟶ X') :
    g ≫ coact Y X' = coact Y X ≫ (Y ⊗ Yᘁ) ◁ g := by
  simp only [coact, Category.assoc]
  rw [← vertex_natural, rightUnitor_inv_naturality_assoc, whisker_exchange_assoc]

/-- **One coaction for all pairs.** The passages for different `Y` agree along every process
`f : Y ⟶ Y'`, so they are the components of one map into the end of `Y ⊗ Yᘁ`, when it exists. -/
theorem coact_dinatural (X : C) {Y Y' : C} (f : Y ⟶ Y') :
    coact Y X ≫ (f ▷ Yᘁ) ▷ X = coact Y' X ≫ (Y' ◁ fᘁ) ▷ X := by
  have h1 := vertex_natural_pair X f (𝟙 (Yᘁ))
  have h2 := vertex_natural_pair X (𝟙 Y') (fᘁ)
  rw [tensorHom_id] at h1
  rw [id_tensorHom] at h2
  have h : η_ Y' (Y'ᘁ) ≫ Y' ◁ fᘁ = η_ Y (Yᘁ) ≫ f ▷ Yᘁ := coevaluation_comp_rightAdjointMate f
  simp only [coact, Category.assoc]
  rw [← h1, ← h2, ← whiskerLeft_comp_assoc, ← whiskerLeft_comp_assoc, h]

end Dual

/-- **Counit.** With an empty second member nothing is met. -/
theorem meeting_unit (X : C) : (meeting (𝟙_ C) X).hom = 𝟙 _ := by
  simp [meeting]

/-- `X₁ ⊗ X₂` passes `Y`: first `X₂` by `a₂`, then `X₁` by `a₁`. -/
def both {X₁ X₂ Y : C} (a₁ : X₁ ⊗ Y ⟶ Y ⊗ X₁) (a₂ : X₂ ⊗ Y ⟶ Y ⊗ X₂) :
    (X₁ ⊗ X₂) ⊗ Y ⟶ Y ⊗ (X₁ ⊗ X₂) :=
  (α_ X₁ X₂ Y).hom ≫ X₁ ◁ a₂ ≫ (α_ X₁ Y X₂).inv ≫ a₁ ▷ X₂ ≫ (α_ Y X₁ X₂).hom

omit [BraidedCategory C] in
theorem pass_both {X₁ X₂ Y Z : C} (a₁ : X₁ ⊗ Y ⟶ Y ⊗ X₁) (a₂ : X₂ ⊗ Y ⟶ Y ⊗ X₂)
    (b₁ : X₁ ⊗ Z ⟶ Z ⊗ X₁) (b₂ : X₂ ⊗ Z ⟶ Z ⊗ X₂) :
    pass (both a₁ a₂) (both b₁ b₂) = (α_ X₁ X₂ (Y ⊗ Z)).hom ≫ X₁ ◁ pass a₂ b₂ ≫
      (α_ X₁ (Y ⊗ Z) X₂).inv ≫ pass a₁ b₁ ▷ X₂ ≫ (α_ (Y ⊗ Z) X₁ X₂).hom := by
  calc pass (both a₁ a₂) (both b₁ b₂)
      = 𝟙 _ ⊗≫ X₁ ◁ a₂ ▷ Z ⊗≫ (a₁ ▷ (X₂ ⊗ Z) ≫ (Y ⊗ X₁) ◁ b₂) ⊗≫ Y ◁ b₁ ▷ X₂ ⊗≫ 𝟙 _ := by
        simp only [pass, both]; monoidal
    _ = 𝟙 _ ⊗≫ X₁ ◁ a₂ ▷ Z ⊗≫ ((X₁ ⊗ Y) ◁ b₂ ≫ a₁ ▷ (Z ⊗ X₂)) ⊗≫ Y ◁ b₁ ▷ X₂ ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]
    _ = _ := by simp only [pass]; monoidal

/-- **Two particles, one pair: two vertices.** If `X₁ ⊗ X₂` passes a pair, `X₂` passes it and then
`X₁` passes it, each by its own mixed vertex, so each meets the pair once. -/
theorem vertex_two (X₁ X₂ Y Z : C) :
    vertex (X₁ ⊗ X₂) Y Z = (α_ X₁ X₂ (Y ⊗ Z)).hom ≫ X₁ ◁ vertex X₂ Y Z ≫
      (α_ X₁ (Y ⊗ Z) X₂).inv ≫ vertex X₁ Y Z ▷ X₂ ≫ (α_ (Y ⊗ Z) X₁ X₂).hom := by
  have h1 : (β_ (X₁ ⊗ X₂) Y).hom = both (β_ X₁ Y).hom (β_ X₂ Y).hom := by
    rw [both, braiding_tensor_left_hom]
  have h2 : (β_ Z (X₁ ⊗ X₂)).inv = both (β_ Z X₁).inv (β_ Z X₂).inv := by
    rw [both, braiding_tensor_right_inv]
  rw [vertex, h1, h2, pass_both]; rfl

/-! ### The vertex and the pairing `cap ∘ (P ⊗ Q) ∘ D² ∘ cup` -/

/-- The first half of the pairing: create the pair `u`, then let `X` meet its first member once. -/
def openMeeting {X Y Z : C} (u : 𝟙_ C ⟶ Y ⊗ Z) : X ⟶ X ⊗ (Y ⊗ Z) :=
  (ρ_ X).inv ≫ X ◁ u ≫ (α_ X Y Z).inv ≫ (meeting X Y).hom ▷ Z ≫ (α_ X Y Z).hom

/-- **The vertex is the first half of the pairing.** Creating a pair and passing it with opposite
signs is `D² ∘ cup`, followed by one invisible passage. -/
theorem crossPair_eq_openMeeting {X Y Z : C} (u : 𝟙_ C ⟶ Y ⊗ Z) :
    (ρ_ X).inv ≫ X ◁ u ≫ vertex X Y Z = openMeeting u ≫ (β_ (Y ⊗ Z) X).inv := by
  have h : (β_ X Y).hom = (meeting X Y).hom ≫ (β_ Y X).inv := by simp [meeting]
  rw [← pass_neg]
  conv_lhs => rw [vertex, h]
  simp [pass, openMeeting]

/-- **The pairing read from the vertex.** Create a pair, pass it with opposite signs, run `P` on the
particle and `Q` on the first member, and close the pair by `m`. The result is the pairing
`m ∘ (P ⊗ Q) ∘ D² ∘ u`. -/
theorem pairing_eq_vertex {X Y Z : C} (u : 𝟙_ C ⟶ Y ⊗ Z) (m : Y ⊗ Z ⟶ 𝟙_ C) (P : X ⟶ X)
    (Q : Y ⟶ Y) :
    openMeeting u ≫ (P ⊗ₘ Q ▷ Z) ≫ X ◁ m ≫ (ρ_ X).hom
      = ((ρ_ X).inv ≫ X ◁ u ≫ vertex X Y Z) ≫ (Q ▷ Z ⊗ₘ P) ≫ m ▷ X ≫ (λ_ X).hom := by
  have h1 : (β_ (Y ⊗ Z) X).inv ≫ (Q ▷ Z ⊗ₘ P) = (P ⊗ₘ Q ▷ Z) ≫ (β_ (Y ⊗ Z) X).inv := by
    rw [Iso.inv_comp_eq, ← Category.assoc, Iso.eq_comp_inv, braiding_naturality]
  have h2 : (β_ (Y ⊗ Z) X).inv ≫ m ▷ X = X ◁ m ≫ (β_ (𝟙_ C) X).inv := by
    rw [Iso.inv_comp_eq, ← Category.assoc, Iso.eq_comp_inv, braiding_naturality_left]
  rw [crossPair_eq_openMeeting, Category.assoc, reassoc_of% h1, reassoc_of% h2,
    braiding_inv_tensorUnit_left]
  simp

end QOU.StandardModel.PhotonPassage
