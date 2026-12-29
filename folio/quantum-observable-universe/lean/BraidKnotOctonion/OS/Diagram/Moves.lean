/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Letters

/-!
# The moves of oriented ribbon diagrams in a linear monoidal category

`Moves z t δ V` is a family of cups, caps and crossings between the objects `V true = ↑` and
`V false = ↓` that satisfies the relations of Brundan's Figure 1. The crossing `X o a b` sends
`V a ⊗ V b` to `V b ⊗ V a`; its strand from the lower left to the upper right is the upper one when
`o = true`. The file derives from the moves the relations (1)–(5) of the presentation, and the
expression of every crossing, cup and cap through `S`, `T`, `C` and `D`.

-- Ref: [brundan2017] Brundan, Representations of the oriented skein category, Figure 1, Theorem 1.1
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.OrientedSkein.Diagram

open CategoryTheory MonoidalCategory QOU.OrientedSkein.OS

universe v u

variable {R : Type*} [CommRing R]
variable {𝒞 : Type u} [Category.{v} 𝒞] [Preadditive 𝒞] [Linear R 𝒞]
  [MonoidalCategory 𝒞] [MonoidalPreadditive 𝒞] [MonoidalLinear R 𝒞]

/-- Cups, caps and crossings with the relations of Figure 1. -/
structure Moves (z t δ : R) (V : Bool → 𝒞) where
  /-- The crossings. -/
  X (o a b : Bool) : V a ⊗ V b ⟶ V b ⊗ V a
  /-- The cup `𝟙 ⟶ ↑↓`. -/
  cupT : 𝟙_ 𝒞 ⟶ V true ⊗ V false
  /-- The cup `𝟙 ⟶ ↓↑`. -/
  cupF : 𝟙_ 𝒞 ⟶ V false ⊗ V true
  /-- The cap `↑↓ ⟶ 𝟙`. -/
  capT : V true ⊗ V false ⟶ 𝟙_ 𝒞
  /-- The cap `↓↑ ⟶ 𝟙`. -/
  capF : V false ⊗ V true ⟶ 𝟙_ 𝒞
  /-- (R0), first zigzag. -/
  zigE : 𝟙 (V true) ⊗≫ V true ◁ cupF ⊗≫ capT ▷ V true ⊗≫ 𝟙 (V true) = 𝟙 (V true)
  zigE' : 𝟙 (V true) ⊗≫ cupT ▷ V true ⊗≫ V true ◁ capF ⊗≫ 𝟙 (V true) = 𝟙 (V true)
  zigF : 𝟙 (V false) ⊗≫ V false ◁ cupT ⊗≫ capF ▷ V false ⊗≫ 𝟙 (V false) = 𝟙 (V false)
  zigF' : 𝟙 (V false) ⊗≫ cupF ▷ V false ⊗≫ V false ◁ capT ⊗≫ 𝟙 (V false) = 𝟙 (V false)
  /-- (R0), a strand slides across the cap `↑↓`. -/
  slideT (o c : Bool) :
    𝟙 (V true ⊗ V c ⊗ V false) ⊗≫ X o true c ▷ V false ⊗≫ V c ◁ capT ⊗≫ 𝟙 (V c) =
      𝟙 _ ⊗≫ V true ◁ X (!o) c false ⊗≫ capT ▷ V c ⊗≫ 𝟙 (V c)
  /-- (R0), a strand slides across the cap `↓↑`. -/
  slideF (o c : Bool) :
    𝟙 (V false ⊗ V c ⊗ V true) ⊗≫ X o false c ▷ V true ⊗≫ V c ◁ capF ⊗≫ 𝟙 (V c) =
      𝟙 _ ⊗≫ V false ◁ X (!o) c true ⊗≫ capF ▷ V c ⊗≫ 𝟙 (V c)
  /-- (RII), two upward strands. -/
  r2 (o : Bool) : X o true true ≫ X (!o) true true = 𝟙 _
  /-- (RII), a downward and an upward strand. -/
  r2F : X true false true ≫ X false true false = 𝟙 _
  /-- (RII), an upward and a downward strand. -/
  r2E : X false true false ≫ X true false true = 𝟙 _
  /-- (RIII). -/
  r3 : leftCross (X true true true) (V true) ≫ (V true ◁ X true true true) ≫
      leftCross (X true true true) (V true) =
    (V true ◁ X true true true) ≫ leftCross (X true true true) (V true) ≫
      (V true ◁ X true true true)
  /-- (FRI). -/
  fr1 : 𝟙 (V true) ⊗≫ cupF ▷ V true ⊗≫ V false ◁ X true true true ⊗≫ capF ▷ V true ⊗≫ 𝟙 _ =
    𝟙 (V true) ⊗≫ V true ◁ cupT ⊗≫ X true true true ▷ V false ⊗≫ V true ◁ capT ⊗≫
      𝟙 (V true)
  /-- (S), the Conway skein relation. -/
  skein : X true true true - X false true true = z • 𝟙 _
  /-- (T), the twist relation. -/
  twist : 𝟙 (V true) ⊗≫ V true ◁ cupT ⊗≫ X true true true ▷ V false ⊗≫ V true ◁ capT ⊗≫
      𝟙 (V true) = t • 𝟙 (V true)
  /-- (D), the dimension relation. -/
  dim : cupT ≫ capT = δ • 𝟙 (𝟙_ 𝒞)

namespace Moves

variable {z t ti δ : R} {V : Bool → 𝒞} (M : Moves z t δ V)

/-- `C` and `D` form an exact pairing. -/
abbrev pair : ExactPairing (V false) (V true) where
  coevaluation' := M.cupF
  evaluation' := M.capT
  coevaluation_evaluation' := by
    rw [← cancel_epi (ρ_ _).inv, ← cancel_mono (λ_ _).hom]
    refine Eq.trans ?_ (M.zigE.trans ?_) <;> monoidal
  evaluation_coevaluation' := by
    rw [← cancel_epi (λ_ _).inv, ← cancel_mono (ρ_ _).hom]
    refine Eq.trans ?_ (M.zigF'.trans ?_) <;> monoidal

/-- A crossing with `↑` on the left, rotated. -/
theorem rot_X (o c : Bool) : letI := M.pair; rot (V false) (M.X o true c) = M.X (!o) c false := by
  letI := M.pair
  change 𝟙 _ ⊗≫ M.cupF ▷ (V c ⊗ V false) ⊗≫ V false ◁ M.X o true c ▷ V false ⊗≫
    (V false ⊗ V c) ◁ M.capT ⊗≫ 𝟙 _ = _
  calc _ = 𝟙 _ ⊗≫ M.cupF ▷ (V c ⊗ V false) ⊗≫ V false ◁ (𝟙 (V true ⊗ V c ⊗ V false) ⊗≫
    M.X o true c ▷ V false ⊗≫
        V c ◁ M.capT ⊗≫ 𝟙 (V c)) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ (M.cupF ▷ (V c ⊗ V false) ≫ (V false ⊗ V true) ◁ M.X (!o) c false) ⊗≫
        V false ◁ M.capT ▷ V c ⊗≫ 𝟙 _ := by
          rw [show 𝟙 (V true ⊗ V c ⊗ V false) ⊗≫ M.X o true c ▷ V false ⊗≫ V c ◁ M.capT ⊗≫
            𝟙 (V c) = _ from
            M.slideT o c]; monoidal
    _ = M.X (!o) c false ⊗≫ (𝟙 (V false) ⊗≫ M.cupF ▷ V false ⊗≫ V false ◁ M.capT ⊗≫
      𝟙 (V false)) ▷ V c
        ⊗≫ 𝟙 _ := by rw [← whisker_exchange]; monoidal
    _ = _ := by rw [M.zigF']; monoidal

theorem X_false_EE : M.X false true true = M.X true true true - z • 𝟙 _ := by
  rw [← M.skein]; abel

theorem X_true_EF : M.X true true false = M.X false true false - z • (M.capT ≫ M.cupF) := by
  letI := M.pair
  have h := M.rot_X false true
  have h1 := M.rot_X true true
  have e : M.X false true true = M.X true true true + (-z) • 𝟙 (V true ⊗ V true) := by
    rw [M.X_false_EE, neg_smul, sub_eq_add_neg]
  rw [e, rot_add, rot_smul, h1, rot_id, neg_smul, ← sub_eq_add_neg] at h
  exact h.symm

/-- The cup `↑↓` followed by the crossing. -/
theorem cup_X : M.cupT ≫ M.X false true false = t • M.cupF := by
  have h : 𝟙 (V true) ⊗≫ V true ◁ (M.cupT ≫ M.X false true false) ⊗≫ M.capT ▷ V true ⊗≫
      𝟙 (V true) = t • 𝟙 (V true) := by
    have s : 𝟙 (V true ⊗ V true ⊗ V false) ⊗≫ M.X true true true ▷ V false ⊗≫ V true ◁ M.capT ⊗≫
        𝟙 (V true) = 𝟙 (V true ⊗ V true ⊗ V false) ⊗≫ V true ◁ M.X false true false ⊗≫
          M.capT ▷ V true ⊗≫ 𝟙 (V true) := M.slideT true true
    rw [← M.twist]
    calc _ = 𝟙 (V true) ⊗≫ V true ◁ M.cupT ⊗≫ (𝟙 (V true ⊗ V true ⊗ V false) ⊗≫
          V true ◁ M.X false true false ⊗≫ M.capT ▷ V true ⊗≫ 𝟙 (V true)) := by monoidal
      _ = _ := by rw [← s]; monoidal
  calc _ = M.cupT ≫ M.X false true false ⊗≫ (𝟙 (V false) ⊗≫
        M.cupF ▷ V false ⊗≫ V false ◁ M.capT ⊗≫ 𝟙 (V false)) ▷ V true ⊗≫
          𝟙 _ := by rw [M.zigF']; monoidal
    _ = 𝟙 _ ⊗≫ (𝟙_ 𝒞 ◁ (M.cupT ≫ M.X false true false) ≫ M.cupF ▷ (V false ⊗ V true)) ⊗≫
        V false ◁ M.capT ▷ V true ⊗≫ 𝟙 _ := by monoidal
    _ = M.cupF ⊗≫ V false ◁ (𝟙 (V true) ⊗≫ V true ◁ (M.cupT ≫ M.X false true false) ⊗≫
        M.capT ▷ V true ⊗≫ 𝟙 (V true)) ⊗≫ 𝟙 _ := by rw [whisker_exchange]; monoidal
    _ = _ := by rw [h, MonoidalLinear.whiskerLeft_smul]; simp [monoidalComp]

/-- `cup ↑↓ = t · T ∘ C`. -/
theorem cup_true : M.cupT = t • (M.cupF ≫ M.X true false true) := by
  rw [← Linear.smul_comp, ← M.cup_X, Category.assoc, M.r2E, Category.comp_id]

/-- The crossing `↑↓` followed by the cap `↓↑`. -/
theorem X_capF : M.X false true false ≫ M.capF = t • M.capT := by
  letI := M.pair
  have h := (M.fr1.trans M.twist)
  rw [show M.X false true false = rot (V false) (M.X true true true) from (M.rot_X true true).symm]
  change (𝟙 _ ⊗≫ M.cupF ▷ (V true ⊗ V false) ⊗≫ V false ◁ M.X true true true ▷ V false ⊗≫
    (V false ⊗ V true) ◁ M.capT ⊗≫ 𝟙 _) ≫ M.capF = _
  calc _ = 𝟙 _ ⊗≫ M.cupF ▷ (V true ⊗ V false) ⊗≫ V false ◁ M.X true true true ▷ V false ⊗≫
        ((V false ⊗ V true) ◁ M.capT ≫ M.capF ▷ 𝟙_ 𝒞) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ (𝟙 (V true) ⊗≫ M.cupF ▷ V true ⊗≫ V false ◁ M.X true true true ⊗≫
        M.capF ▷ V true ⊗≫ 𝟙 (V true)) ▷ V false ⊗≫ M.capT ⊗≫ 𝟙 _ := by
          rw [whisker_exchange]; monoidal
    _ = _ := by
          rw [h, MonoidalLinear.smul_whiskerRight]
          simp [monoidalComp]

/-- `cap ↓↑ = t · D ∘ T`. -/
theorem cap_false : M.capF = t • (M.X true false true ≫ M.capT) := by
  rw [← Linear.comp_smul, ← M.X_capF, ← Category.assoc, M.r2F, Category.id_comp]

/-- The rotation to the other side. -/
def rotR {U W : 𝒞} (b : U ⊗ V true ⟶ V true ⊗ W) : V false ⊗ U ⟶ W ⊗ V false :=
  𝟙 (V false ⊗ U) ⊗≫ (V false ⊗ U) ◁ M.cupT ⊗≫ V false ◁ b ▷ V false ⊗≫
    M.capF ▷ (W ⊗ V false) ⊗≫ 𝟙 (W ⊗ V false)

theorem rotR_X (o c : Bool) : M.rotR (M.X o c true) = M.X (!o) false c := by
  have h : 𝟙 (V false ⊗ V c ⊗ V true) ⊗≫ M.X (!o) false c ▷ V true ⊗≫ V c ◁ M.capF ⊗≫ 𝟙 (V c) =
      𝟙 (V false ⊗ V c ⊗ V true) ⊗≫ V false ◁ M.X o c true ⊗≫ M.capF ▷ V c ⊗≫ 𝟙 (V c) := by
    simpa using M.slideF (!o) c
  calc _ = 𝟙 (V false ⊗ V c) ⊗≫ (V false ⊗ V c) ◁ M.cupT ⊗≫ (𝟙 (V false ⊗ V c ⊗ V true) ⊗≫
        V false ◁ M.X o c true ⊗≫ M.capF ▷ V c ⊗≫ 𝟙 (V c)) ▷ V false ⊗≫ 𝟙 _ := by
          rw [rotR]; monoidal
    _ = 𝟙 (V false ⊗ V c) ⊗≫ ((V false ⊗ V c) ◁ M.cupT ≫ M.X (!o) false c ▷ (V true ⊗ V false)) ⊗≫
        V c ◁ M.capF ▷ V false ⊗≫ 𝟙 _ := by rw [← h]; monoidal
    _ = M.X (!o) false c ⊗≫ V c ◁ (𝟙 (V false) ⊗≫ V false ◁ M.cupT ⊗≫ M.capF ▷ V false ⊗≫
        𝟙 (V false)) ⊗≫ 𝟙 _ := by rw [whisker_exchange]; monoidal
    _ = _ := by rw [M.zigF]; monoidal

theorem rotR_id : M.rotR (𝟙 (V true ⊗ V true)) = M.capF ≫ M.cupT := by
  calc _ = 𝟙 _ ⊗≫ ((V false ⊗ V true) ◁ M.cupT ≫ M.capF ▷ (V true ⊗ V false)) ⊗≫ 𝟙 _ := by
        rw [rotR]; monoidal
    _ = _ := by rw [whisker_exchange]; monoidal

theorem X_false_FE : M.X false false true = M.X true false true +
    (z * t ^ 2) • (M.X true false true ≫ M.capT ≫ M.cupF ≫ M.X true false true) := by
  have h : M.X false false true = M.X true false true + z • (M.capF ≫ M.cupT) := by
    rw [← M.rotR_id, show M.X false false true = _ from (M.rotR_X true true).symm,
      show M.X true false true = _ from (M.rotR_X false true).symm,
      show M.X true true true = M.X false true true + z • 𝟙 _ by rw [← M.skein]; abel]
    simp [rotR, monoidalComp, Preadditive.add_comp, Preadditive.comp_add]
  rw [h, M.cup_true, M.cap_false]
  simp only [Linear.smul_comp, Linear.comp_smul, smul_smul, Category.assoc]
  congr 2; ring

/-- The sideways crossing, twice. -/
theorem X_true_FF : letI := M.pair
    M.X true false false = rot (V false) (rot (V false) (M.X true true true)) := by
  letI := M.pair
  rw [M.rot_X true true]; exact (M.rot_X false false).symm

theorem X_false_FF : M.X false false false = M.X true false false - z • 𝟙 _ := by
  letI := M.pair
  have h : M.X true true false = M.X false true false + (-z) • rot (V false) (𝟙 _) := by
    rw [M.X_true_EF, rot_id, neg_smul, ← sub_eq_add_neg]; rfl
  rw [show M.X false false false = _ from (M.rot_X true false).symm, h, rot_add, rot_smul,
    rot_rot_id, neg_smul, ← sub_eq_add_neg]
  congr 1; exact M.rot_X false false

/-- Relation (5). -/
theorem five : t • (M.cupF ≫ M.X true false true ≫ M.capT) = δ • 𝟙 (𝟙_ 𝒞) := by
  rw [← M.dim, M.cup_true, Linear.smul_comp, Category.assoc]

end Moves

end QOU.OrientedSkein.Diagram
