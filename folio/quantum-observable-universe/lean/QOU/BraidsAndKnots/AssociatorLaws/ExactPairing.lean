import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

/-!
# Duals from invertible zigzags

Bean `qou-tnz5`. In a monoidal category, let `η : 𝟙 ⟶ X ⊗ Y` and `ε : Y ⊗ X ⟶ 𝟙` be morphisms whose
two zigzags are isomorphisms, not necessarily identities. Then `X` and `Y` are dual
(`exactPairingOfIso`), with the same `η` and a corrected `ε`.

Correcting `ε` by the inverse of the first zigzag makes the first zigzag the identity; correcting it
by the inverse of the second makes the second one the identity. The two corrections agree
(`eval_unique`), as a left inverse and a right inverse of the same element do.

Base ring (§7c): none; any monoidal category. Sorry-free.
-/

universe v u

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory

variable {D : Type u} [Category.{v} D] [MonoidalCategory D] {X Y : D}

/-- The zigzag `X ⟶ X` of `η` and `ε`. -/
def zigX (η : 𝟙_ D ⟶ X ⊗ Y) (ε : Y ⊗ X ⟶ 𝟙_ D) : X ⟶ X :=
  (λ_ X).inv ≫ η ▷ X ≫ (α_ X Y X).hom ≫ X ◁ ε ≫ (ρ_ X).hom

/-- The zigzag `Y ⟶ Y` of `η` and `ε`. -/
def zigY (η : 𝟙_ D ⟶ X ⊗ Y) (ε : Y ⊗ X ⟶ 𝟙_ D) : Y ⟶ Y :=
  (ρ_ Y).inv ≫ Y ◁ η ≫ (α_ Y X Y).inv ≫ ε ▷ Y ≫ (λ_ Y).hom

/-- Precomposing `ε` with an endomorphism of `X` precomposes the first zigzag. -/
theorem zigX_comp (η : 𝟙_ D ⟶ X ⊗ Y) (ε : Y ⊗ X ⟶ 𝟙_ D) (f : X ⟶ X) :
    zigX η (Y ◁ f ≫ ε) = f ≫ zigX η ε := by
  have h : η ▷ X ≫ (α_ X Y X).hom ≫ X ◁ Y ◁ f = 𝟙_ D ◁ f ≫ η ▷ X ≫ (α_ X Y X).hom := by
    rw [whisker_exchange_assoc]; simp
  simp only [zigX, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  rw [reassoc_of% h]
  simp

/-- Precomposing `ε` with an endomorphism of `Y` precomposes the second zigzag. -/
theorem zigY_comp (η : 𝟙_ D ⟶ X ⊗ Y) (ε : Y ⊗ X ⟶ 𝟙_ D) (g : Y ⟶ Y) :
    zigY η (g ▷ X ≫ ε) = g ≫ zigY η ε := by
  have h : Y ◁ η ≫ (α_ Y X Y).inv ≫ g ▷ X ▷ Y = g ▷ 𝟙_ D ≫ Y ◁ η ≫ (α_ Y X Y).inv := by
    rw [← whisker_exchange_assoc]; simp
  simp only [zigY, comp_whiskerRight, Category.assoc]
  rw [reassoc_of% h]
  simp

/-- If `ε₁` satisfies the first zigzag identity and `ε₂` the second, then `ε₁ = ε₂`. -/
theorem eval_unique (η : 𝟙_ D ⟶ X ⊗ Y) (ε₁ ε₂ : Y ⊗ X ⟶ 𝟙_ D) (h₁ : zigX η ε₁ = 𝟙 X)
    (h₂ : zigY η ε₂ = 𝟙 Y) : ε₁ = ε₂ := by
  calc ε₁ = zigY η ε₂ ▷ X ≫ ε₁ := by rw [h₂]; simp
    _ = 𝟙 _ ⊗≫ Y ◁ η ▷ X ⊗≫ (ε₂ ▷ (Y ⊗ X) ≫ 𝟙_ D ◁ ε₁) ⊗≫ 𝟙 _ := by
        rw [zigY]; monoidal
    _ = 𝟙 _ ⊗≫ Y ◁ η ▷ X ⊗≫ ((Y ⊗ X) ◁ ε₁ ≫ ε₂ ▷ 𝟙_ D) ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]
    _ = Y ◁ zigX η ε₁ ≫ ε₂ := by rw [zigX]; monoidal
    _ = ε₂ := by rw [h₁]; simp

/-- **Duals from invertible zigzags.** -/
noncomputable def exactPairingOfIso (η : 𝟙_ D ⟶ X ⊗ Y) (ε : Y ⊗ X ⟶ 𝟙_ D) [IsIso (zigX η ε)]
    [IsIso (zigY η ε)] : ExactPairing X Y :=
  have h₁ : zigX η (Y ◁ inv (zigX η ε) ≫ ε) = 𝟙 X := by rw [zigX_comp, IsIso.inv_hom_id]
  have h₂ : zigY η (inv (zigY η ε) ▷ X ≫ ε) = 𝟙 Y := by rw [zigY_comp, IsIso.inv_hom_id]
  { coevaluation' := η
    evaluation' := Y ◁ inv (zigX η ε) ≫ ε
    coevaluation_evaluation' := by
      rw [eval_unique η _ _ h₁ h₂, ← cancel_epi (ρ_ Y).inv, ← cancel_mono (λ_ Y).hom]
      simpa [zigY] using h₂
    evaluation_coevaluation' := by
      rw [← cancel_epi (λ_ X).inv, ← cancel_mono (ρ_ X).hom]
      simpa [zigX] using h₁ }

end QOU.KZ.AssociatorLaws
