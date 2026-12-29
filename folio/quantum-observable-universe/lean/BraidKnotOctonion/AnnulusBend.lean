/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.AnnulusRowEigen
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Bending a strand of the annulus

For a pairing of `F` and `E`, an endomorphism of `F` in the annulus bends to one of `E` (`bend`). The two
sides of the strand change places (`bend_sideL`, `bend_sideR`), and the turn of `F` bends to the inverse
of the turn of `E` (`turn_bend`).

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §1
-/

namespace QOU.OrientedSkein.AnnulusRow

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.Meridian

universe r v w

section General

variable {D : Type w} [Category.{v} D] [MonoidalCategory D] {E F : D}

/-- bend an endomorphism of `F` to one of `E` -/
def bend (n : 𝟙_ D ⟶ F ⊗ E) (e : E ⊗ F ⟶ 𝟙_ D) (f : F ⟶ F) : E ⟶ E :=
  (ρ_ E).inv ≫ E ◁ n ≫ E ◁ (f ▷ E) ≫ (α_ E F E).inv ≫ e ▷ E ≫ (λ_ E).hom

variable {n : 𝟙_ D ⟶ F ⊗ E} {e : E ⊗ F ⟶ 𝟙_ D}

theorem bend_id (z : (ρ_ E).inv ≫ E ◁ n ≫ (α_ E F E).inv ≫ e ▷ E ≫ (λ_ E).hom = 𝟙 _) :
    bend n e (𝟙 F) = 𝟙 E := by
  rw [bend, id_whiskerRight, MonoidalCategory.whiskerLeft_id, Category.id_comp, z]

theorem bend_sideL (X : 𝟙_ D ⟶ 𝟙_ D) (f : F ⟶ F) : bend n e (sideL F X ≫ f) = sideR E X ≫ bend n e f := by
  have h : E ◁ (sideL F X ▷ E) ≫ (α_ E F E).inv = (α_ E F E).inv ≫ (E ⊗ F) ◁ sideR E X := by
    rw [← whisker_mid]; unfold sideR; monoidal
  have h1 : E ◁ (sideL F X ▷ E) ≫ E ◁ (f ▷ E) = E ◁ (f ▷ E) ≫ E ◁ (sideL F X ▷ E) := by
    rw [← MonoidalCategory.whiskerLeft_comp, ← comp_whiskerRight, sideL_natural, comp_whiskerRight,
      MonoidalCategory.whiskerLeft_comp]
  rw [bend, comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc, reassoc_of% h1,
    reassoc_of% h, whisker_exchange_assoc, leftUnitor_naturality, sideR_natural]
  simp only [bend, Category.assoc]

theorem bend_sideR (X : 𝟙_ D ⟶ 𝟙_ D) (f : F ⟶ F) :
    bend n e (sideR F X ≫ f) = sideL E X ≫ bend n e f := by
  have h : n ≫ sideR F X ▷ E = X ≫ n := by
    rw [sideR_whisker, ← sideR_natural, sideR_unit]
  have h1 : (ρ_ E).inv ≫ E ◁ X = sideL E X ≫ (ρ_ E).inv := by simp [sideL]
  rw [bend, comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, Category.assoc,
    ← MonoidalCategory.whiskerLeft_comp_assoc E n, h, MonoidalCategory.whiskerLeft_comp, Category.assoc,
    reassoc_of% h1]
  rfl

theorem bend_comp [ExactPairing F E] (f g : F ⟶ F) :
    bend (η_ F E) (ε_ F E) (f ≫ g) = bend (η_ F E) (ε_ F E) g ≫ bend (η_ F E) (ε_ F E) f := by
  letI : HasRightDual F := ⟨E⟩
  exact comp_rightAdjointMate (f := f) (g := g)

theorem bend_comp' (h1 : E ◁ n ≫ (α_ E F E).inv ≫ e ▷ E = (ρ_ E).hom ≫ (λ_ E).inv)
    (h2 : n ▷ F ≫ (α_ F E F).hom ≫ F ◁ e = (λ_ F).hom ≫ (ρ_ F).inv) (f g : F ⟶ F) :
    bend n e (f ≫ g) = bend n e g ≫ bend n e f := by
  letI : ExactPairing F E := ⟨n, e, h1, h2⟩
  exact bend_comp f g

section Linear

variable [Preadditive D] [MonoidalPreadditive D]

theorem bend_add (f g : F ⟶ F) : bend n e (f + g) = bend n e f + bend n e g := by simp [bend]

variable {R : Type*} [CommRing R] [Linear R D] [MonoidalLinear R D]

theorem bend_smul (c : R) (f : F ⟶ F) : bend n e (c • f) = c • bend n e f := by simp [bend]

end Linear

end General

variable {R : Type r} [CommRing R] {C : Type w} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C] {E F : C}
  [ExactPairing F E]

/-- the pairing in the annulus -/
noncomputable abbrev pairA (R : Type r) [CommRing R] [Linear R C] [MonoidalLinear R C] (F E : C)
    [ExactPairing F E] : ExactPairing (⟨F⟩ : HTr R C) ⟨E⟩ where
  coevaluation' := incl.map (η_ F E)
  evaluation' := incl.map (ε_ F E)
  coevaluation_evaluation' := by
    have h := congrArg (incl (R := R)).map (ExactPairing.coevaluation_evaluation F E)
    rw [incl_whiskerLeft, incl_whiskerRight]
    simp only [Functor.map_comp] at h
    exact h
  evaluation_coevaluation' := by
    have h := congrArg (incl (R := R)).map (ExactPairing.evaluation_coevaluation F E)
    rw [incl_whiskerLeft, incl_whiskerRight]
    simp only [Functor.map_comp] at h
    exact h

/-- **The turn of `F` bends to the inverse of the turn of `E`.** -/
theorem turn_bend :
    turn R E ≫ bend ((incl (R := R)).map (η_ F E)) (incl.map (ε_ F E)) (turn R F) = 𝟙 _ := by
  letI := pairA R F E
  have t : turn R E ▷ (⟨F⟩ : HTr R C) ≫ (⟨E⟩ : HTr R C) ◁ turn R F = turn R (E ⊗ F) := by
    rw [turn_tensor, whiskerLeft_turn]
  have h : turn R (E ⊗ F) ≫ incl.map (ε_ F E) = incl.map (ε_ F E) := by
    rw [← turn_natural, turn_unit]; exact Category.comp_id _
  have z : (ρ_ (⟨E⟩ : HTr R C)).inv ≫ (⟨E⟩ : HTr R C) ◁ incl.map (η_ F E) ≫
      (α_ (⟨E⟩ : HTr R C) ⟨F⟩ ⟨E⟩).inv ≫ incl.map (ε_ F E) ▷ (⟨E⟩ : HTr R C) ≫
        (λ_ (⟨E⟩ : HTr R C)).hom = 𝟙 _ := by
    have := ExactPairing.coevaluation_evaluation_assoc (⟨F⟩ : HTr R C) ⟨E⟩ (λ_ _).hom
    refine (congrArg ((ρ_ (⟨E⟩ : HTr R C)).inv ≫ ·) this).trans ?_
    simp
  have k : turn R E ▷ ((⟨F⟩ : HTr R C) ⊗ ⟨E⟩) ≫ (⟨E⟩ : HTr R C) ◁ (turn R F ▷ (⟨E⟩ : HTr R C)) ≫
      (α_ (⟨E⟩ : HTr R C) ⟨F⟩ ⟨E⟩).inv ≫ incl.map (ε_ F E) ▷ (⟨E⟩ : HTr R C) =
      (α_ (⟨E⟩ : HTr R C) ⟨F⟩ ⟨E⟩).inv ≫ incl.map (ε_ F E) ▷ (⟨E⟩ : HTr R C) := by
    rw [associator_inv_naturality_middle_assoc, associator_inv_naturality_left_assoc,
      ← comp_whiskerRight, ← comp_whiskerRight, reassoc_of% t]
    exact congrArg (fun f => (α_ (⟨E⟩ : HTr R C) ⟨F⟩ ⟨E⟩).inv ≫ f ▷ (⟨E⟩ : HTr R C)) h
  rw [bend, rightUnitor_inv_naturality_assoc, ← whisker_exchange_assoc, reassoc_of% k, z]

end QOU.OrientedSkein.AnnulusRow
