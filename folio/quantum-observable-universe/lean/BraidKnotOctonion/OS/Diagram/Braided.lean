/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Diagram.Moves
import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# The moves in a braided category

Let `V false` be a left dual of `V true` in a linear braided category, and suppose that `t` on each
strand is compatible with the cup and the cap. Then the braiding, its inverse and the two pairings
satisfy the moves of Figure 1.

-- Ref: [brundan2017] Brundan, Representations of the oriented skein category, Figure 1
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.Diagram

open CategoryTheory MonoidalCategory QOU.OrientedSkein.OS

universe v u

noncomputable section

section Slide

variable {𝒞 : Type u} [Category.{v} 𝒞] [MonoidalCategory 𝒞] [BraidedCategory 𝒞]

theorem slide_pos {a b : 𝒞} (c : 𝒞) (e : a ⊗ b ⟶ 𝟙_ 𝒞) :
    𝟙 (a ⊗ c ⊗ b) ⊗≫ (β_ a c).hom ▷ b ⊗≫ c ◁ e ⊗≫ 𝟙 c =
      𝟙 (a ⊗ c ⊗ b) ⊗≫ a ◁ (β_ b c).inv ⊗≫ e ▷ c ⊗≫ 𝟙 c := by
  have h := BraidedCategory.braiding_naturality_left e c
  rw [BraidedCategory.braiding_tensor_left_hom, braiding_tensorUnit_left] at h
  symm
  calc _ = 𝟙 (a ⊗ c ⊗ b) ⊗≫ a ◁ (β_ b c).inv ⊗≫ (e ▷ c ≫ (λ_ c).hom ≫ (ρ_ c).inv) ⊗≫ 𝟙 c := by
        monoidal
    _ = 𝟙 (a ⊗ c ⊗ b) ⊗≫ a ◁ ((β_ b c).inv ≫ (β_ b c).hom) ⊗≫ (β_ a c).hom ▷ b ⊗≫ c ◁ e ⊗≫
        𝟙 c := by rw [h]; monoidal
    _ = _ := by rw [Iso.inv_hom_id]; monoidal

theorem slide_neg {a b : 𝒞} (c : 𝒞) (e : a ⊗ b ⟶ 𝟙_ 𝒞) :
    𝟙 (a ⊗ c ⊗ b) ⊗≫ (β_ c a).inv ▷ b ⊗≫ c ◁ e ⊗≫ 𝟙 c =
      𝟙 (a ⊗ c ⊗ b) ⊗≫ a ◁ (β_ c b).hom ⊗≫ e ▷ c ⊗≫ 𝟙 c := by
  have h := BraidedCategory.braiding_naturality_right c e
  rw [BraidedCategory.braiding_tensor_right_hom, braiding_tensorUnit_right] at h
  calc _ = 𝟙 (a ⊗ c ⊗ b) ⊗≫ (β_ c a).inv ▷ b ⊗≫ (c ◁ e ≫ (ρ_ c).hom ≫ (λ_ c).inv) ⊗≫ 𝟙 c := by
        monoidal
    _ = 𝟙 (a ⊗ c ⊗ b) ⊗≫ ((β_ c a).inv ≫ (β_ c a).hom) ▷ b ⊗≫ a ◁ (β_ c b).hom ⊗≫ e ▷ c ⊗≫
        𝟙 c := by rw [h]; monoidal
    _ = _ := by rw [Iso.inv_hom_id]; monoidal

end Slide

variable {R : Type*} [CommRing R]
variable {𝒞 : Type u} [Category.{v} 𝒞] [Preadditive 𝒞] [Linear R 𝒞]
  [MonoidalCategory 𝒞] [MonoidalPreadditive 𝒞] [MonoidalLinear R 𝒞] [BraidedCategory 𝒞]

/-- The crossing given by the braiding or its inverse. -/
def bX (V : Bool → 𝒞) : ∀ _ a b : Bool, V a ⊗ V b ⟶ V b ⊗ V a
  | true, a, b => (β_ (V a) (V b)).hom
  | false, a, b => (β_ (V b) (V a)).inv

/-- **The moves in a braided category.** -/
def ofBraided {z t δ : R} (V : Bool → 𝒞) [ExactPairing (V false) (V true)]
    (cupT : 𝟙_ 𝒞 ⟶ V true ⊗ V false) (capF : V false ⊗ V true ⟶ 𝟙_ 𝒞)
    (hcup : cupT = t • (η_ (V false) (V true) ≫ (β_ (V false) (V true)).hom))
    (hcap : capF = t • ((β_ (V false) (V true)).hom ≫ ε_ (V false) (V true)))
    (hs : (β_ (V true) (V true)).hom - (β_ (V true) (V true)).inv = z • 𝟙 _)
    (hC : (t * t) • (η_ (V false) (V true) ≫ (β_ (V false) (V true)).hom ≫
      (β_ (V true) (V false)).hom) = η_ (V false) (V true))
    (hdim : t • (η_ (V false) (V true) ≫ (β_ (V false) (V true)).hom ≫ ε_ (V false) (V true)) =
      δ • 𝟙 (𝟙_ 𝒞)) : Moves z t δ V := by
  have e1 : t • cupT = η_ (V false) (V true) ≫ (β_ (V true) (V false)).inv := by
    rw [Iso.eq_comp_inv, hcup, smul_smul, Linear.smul_comp, Category.assoc, hC]
  have e2 : cupT ≫ (β_ (V false) (V true)).inv = t • η_ (V false) (V true) := by
    rw [hcup, Linear.smul_comp, Category.assoc, Iso.hom_inv_id, Category.comp_id]
  letI sw := BraidedCategory.exactPairing_swap (V false) (V true)
  have s1 : η_ (V true) (V false) = t • cupT := e1.symm
  have s2 : t • ε_ (V true) (V false) = capF := hcap.symm
  have z1 : 𝟙 (V true) ⊗≫ cupT ▷ V true ⊗≫ V true ◁ capF ⊗≫ 𝟙 (V true) = 𝟙 (V true) := by
    have h := ExactPairing.evaluation_coevaluation'' (V true) (V false)
    rw [s1] at h
    rw [← s2, MonoidalLinear.whiskerLeft_smul]
    rw [MonoidalLinear.smul_whiskerRight] at h
    calc _ = 𝟙 (V true) ⊗≫ ((t • cupT ▷ V true) ⊗≫ V true ◁ ε_ (V true) (V false)) ⊗≫
          𝟙 (V true) := by simp [monoidalComp]
      _ = _ := by rw [h]; monoidal
  have z2 : 𝟙 (V false) ⊗≫ V false ◁ cupT ⊗≫ capF ▷ V false ⊗≫ 𝟙 (V false) = 𝟙 (V false) := by
    have h := ExactPairing.coevaluation_evaluation'' (V true) (V false)
    rw [s1] at h
    rw [← s2, MonoidalLinear.smul_whiskerRight]
    rw [MonoidalLinear.whiskerLeft_smul] at h
    calc _ = 𝟙 (V false) ⊗≫ ((t • V false ◁ cupT) ⊗≫ ε_ (V true) (V false) ▷ V false) ⊗≫
          𝟙 (V false) := by simp [monoidalComp]
      _ = _ := by rw [h]; monoidal
  have tw : 𝟙 (V true) ⊗≫ V true ◁ cupT ⊗≫ (β_ (V true) (V true)).hom ▷ V false ⊗≫
      V true ◁ ε_ (V false) (V true) ⊗≫ 𝟙 (V true) = t • 𝟙 (V true) := by
    calc _ = 𝟙 (V true) ⊗≫ V true ◁ cupT ⊗≫ (𝟙 (V true ⊗ V true ⊗ V false) ⊗≫
          (β_ (V true) (V true)).hom ▷ V false ⊗≫ V true ◁ ε_ (V false) (V true) ⊗≫
            𝟙 (V true)) := by monoidal
      _ = 𝟙 (V true) ⊗≫ V true ◁ (cupT ≫ (β_ (V false) (V true)).inv) ⊗≫
          ε_ (V false) (V true) ▷ V true ⊗≫ 𝟙 (V true) := by rw [slide_pos]; monoidal
      _ = t • (𝟙 (V true) ⊗≫ (V true ◁ η_ (V false) (V true) ⊗≫ ε_ (V false) (V true) ▷ V true) ⊗≫
          𝟙 (V true)) := by rw [e2]; simp [monoidalComp]
      _ = _ := by rw [ExactPairing.coevaluation_evaluation'']; congr 1; monoidal
  exact
  { X := bX V
    cupT := cupT
    cupF := η_ (V false) (V true)
    capT := ε_ (V false) (V true)
    capF := capF
    zigE := by
      calc _ = 𝟙 (V true) ⊗≫ (V true ◁ η_ (V false) (V true) ⊗≫ ε_ (V false) (V true) ▷ V true) ⊗≫
            𝟙 (V true) := by monoidal
        _ = _ := by rw [ExactPairing.coevaluation_evaluation'']; monoidal
    zigE' := z1
    zigF := z2
    zigF' := by
      calc _ = 𝟙 (V false) ⊗≫ (η_ (V false) (V true) ▷ V false ⊗≫
            V false ◁ ε_ (V false) (V true)) ⊗≫ 𝟙 (V false) := by monoidal
        _ = _ := by rw [ExactPairing.evaluation_coevaluation'']; monoidal
    slideT := fun o c => by
      cases o
      · exact slide_neg (V c) _
      · exact slide_pos (V c) _
    slideF := fun o c => by
      cases o
      · exact slide_neg (V c) _
      · exact slide_pos (V c) _
    r2 := fun o => by
      cases o
      · exact Iso.inv_hom_id _
      · exact Iso.hom_inv_id _
    r2F := Iso.hom_inv_id _
    r2E := Iso.inv_hom_id _
    r3 := by
      have h := BraidedCategory.yang_baxter (V true) (V true) (V true)
      simp only [leftCross, bX]
      rw [← cancel_epi (α_ (V true) (V true) (V true)).hom] at *
      simpa using h
    fr1 := by
      refine Eq.trans ?_ tw.symm
      calc _ = 𝟙 (V true) ⊗≫ η_ (V false) (V true) ▷ V true ⊗≫
            (𝟙 (V false ⊗ V true ⊗ V true) ⊗≫ V false ◁ (β_ (V true) (V true)).hom ⊗≫
              capF ▷ V true ⊗≫ 𝟙 (V true)) := by simp only [bX]; monoidal
        _ = 𝟙 (V true) ⊗≫ (η_ (V false) (V true) ≫ (β_ (V true) (V false)).inv) ▷ V true ⊗≫
            V true ◁ capF ⊗≫ 𝟙 (V true) := by rw [← slide_neg]; monoidal
        _ = t • (𝟙 (V true) ⊗≫ cupT ▷ V true ⊗≫ V true ◁ capF ⊗≫ 𝟙 (V true)) := by
            rw [← e1]; simp [monoidalComp]
        _ = _ := by rw [z1]
    skein := hs
    twist := tw
    dim := by rw [hcup, Linear.smul_comp, Category.assoc, hdim] }

end

end QOU.OrientedSkein.Diagram
