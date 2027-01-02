/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Unique
import MathlibExt.RigidTensorDual
import Mathlib.CategoryTheory.Monoidal.Center

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Rotating a crossing

Bend one strand of `b : E ⊗ U ⟶ V ⊗ E` around, using the pairing of `F` and `E`: the result
`rot F b : U ⊗ F ⟶ F ⊗ V` crosses `F`. Rotation is natural (`rot_natural`), respects tensor
products (`rot_tensor`), and turns the cup and cap (`cup_rot`, `rot_cap`).

-- Ref: [morton-2001-skein-murphy] Morton, Skein theory and the Murphy operators
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory

universe v u

noncomputable section

section Rot

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {E : C}

/-- Rotate a crossing with the strand `E` to one with its dual `F`. -/
def rot (F : C) [ExactPairing F E] {U V : C} (b : E ⊗ U ⟶ V ⊗ E) : U ⊗ F ⟶ F ⊗ V :=
  𝟙 _ ⊗≫ η_ F E ▷ (U ⊗ F) ⊗≫ F ◁ b ▷ F ⊗≫ (F ⊗ V) ◁ ε_ F E ⊗≫ 𝟙 _

variable {F : C} [ExactPairing F E]

theorem rot_def {U V : C} (b : E ⊗ U ⟶ V ⊗ E) : rot F b =
    𝟙 _ ⊗≫ η_ F E ▷ (U ⊗ F) ⊗≫ F ◁ b ▷ F ⊗≫ (F ⊗ V) ◁ ε_ F E ⊗≫ 𝟙 _ := rfl

theorem rot_natural {U V U' V' : C} {b : E ⊗ U ⟶ V ⊗ E} {b' : E ⊗ U' ⟶ V' ⊗ E} {f : U ⟶ U'}
    {g : V ⟶ V'} (h : E ◁ f ≫ b' = b ≫ g ▷ E) : f ▷ F ≫ rot F b' = rot F b ≫ F ◁ g := by
  calc _ = 𝟙 _ ⊗≫ (𝟙_ C ◁ (f ▷ F) ≫ η_ F E ▷ (U' ⊗ F)) ⊗≫ F ◁ b' ▷ F ⊗≫
        (F ⊗ V') ◁ ε_ F E ⊗≫ 𝟙 _ := by rw [rot]; monoidal
    _ = 𝟙 _ ⊗≫ η_ F E ▷ (U ⊗ F) ⊗≫ F ◁ (E ◁ f ≫ b') ▷ F ⊗≫ (F ⊗ V') ◁ ε_ F E ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ η_ F E ▷ (U ⊗ F) ⊗≫ F ◁ b ▷ F ⊗≫ F ◁ (g ▷ (E ⊗ F) ≫ V' ◁ ε_ F E) ⊗≫ 𝟙 _ := by
        rw [h]; monoidal
    _ = _ := by rw [← whisker_exchange, rot]; monoidal

/-- the cup slides through -/
theorem cup_rot {U V : C} (b : E ⊗ U ⟶ V ⊗ E) :
    𝟙 U ⊗≫ η_ F E ▷ U ⊗≫ F ◁ b ⊗≫ 𝟙 (F ⊗ V ⊗ E) =
      𝟙 U ⊗≫ U ◁ η_ F E ⊗≫ rot F b ▷ E ⊗≫ 𝟙 (F ⊗ V ⊗ E) := by
  symm
  calc _ = 𝟙 U ⊗≫ (𝟙_ C ◁ (U ◁ η_ F E) ≫ η_ F E ▷ (U ⊗ F ⊗ E)) ⊗≫ F ◁ b ▷ (F ⊗ E) ⊗≫
        (F ⊗ V) ◁ (ε_ F E ▷ E) ⊗≫ 𝟙 (F ⊗ V ⊗ E) := by rw [rot]; monoidal
    _ = 𝟙 U ⊗≫ η_ F E ▷ U ⊗≫ F ◁ ((E ⊗ U) ◁ η_ F E ≫ b ▷ (F ⊗ E)) ⊗≫
        (F ⊗ V) ◁ (ε_ F E ▷ E) ⊗≫ 𝟙 (F ⊗ V ⊗ E) := by rw [whisker_exchange]; monoidal
    _ = 𝟙 U ⊗≫ η_ F E ▷ U ⊗≫ F ◁ b ⊗≫ (F ⊗ V) ◁ (E ◁ η_ F E ⊗≫ ε_ F E ▷ E) ⊗≫
        𝟙 (F ⊗ V ⊗ E) := by rw [whisker_exchange]; monoidal
    _ = _ := by rw [ExactPairing.coevaluation_evaluation'']; monoidal

/-- the cap slides through -/
theorem rot_cap {U V : C} (b : E ⊗ U ⟶ V ⊗ E) :
    𝟙 (E ⊗ U ⊗ F) ⊗≫ b ▷ F ⊗≫ V ◁ ε_ F E ⊗≫ 𝟙 V =
      𝟙 (E ⊗ U ⊗ F) ⊗≫ E ◁ rot F b ⊗≫ ε_ F E ▷ V ⊗≫ 𝟙 V := by
  symm
  calc _ = 𝟙 _ ⊗≫ E ◁ η_ F E ▷ (U ⊗ F) ⊗≫ (E ⊗ F) ◁ b ▷ F ⊗≫
        ((E ⊗ F) ◁ (V ◁ ε_ F E) ≫ ε_ F E ▷ (V ⊗ 𝟙_ C)) ⊗≫ 𝟙 V := by rw [rot]; monoidal
    _ = 𝟙 _ ⊗≫ E ◁ η_ F E ▷ (U ⊗ F) ⊗≫ ((E ⊗ F) ◁ b ≫ ε_ F E ▷ (V ⊗ E)) ▷ F ⊗≫
        V ◁ ε_ F E ⊗≫ 𝟙 V := by rw [whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ (E ◁ η_ F E ⊗≫ ε_ F E ▷ E) ▷ (U ⊗ F) ⊗≫ b ▷ F ⊗≫
        V ◁ ε_ F E ⊗≫ 𝟙 V := by rw [whisker_exchange]; monoidal
    _ = _ := by rw [ExactPairing.coevaluation_evaluation'']; monoidal

/-- rotating a composite of two crossings -/
theorem rot_tensor {U U' : C} (b : E ⊗ U ⟶ U ⊗ E) (b' : E ⊗ U' ⟶ U' ⊗ E) :
    rot F ((α_ E U U').inv ≫ b ▷ U' ≫ (α_ U E U').hom ≫ U ◁ b' ≫ (α_ U U' E).inv) =
      (α_ U U' F).hom ≫ U ◁ rot F b' ≫ (α_ U F U').inv ≫ rot F b ▷ U' ≫ (α_ F U U').hom := by
  symm
  calc _ = 𝟙 _ ⊗≫ (𝟙_ C ◁ (U ◁ rot F b') ≫ η_ F E ▷ (U ⊗ F ⊗ U')) ⊗≫ F ◁ b ▷ (F ⊗ U') ⊗≫
        (F ⊗ U) ◁ ε_ F E ▷ U' ⊗≫ 𝟙 _ := by rw [rot_def b]; monoidal
    _ = 𝟙 _ ⊗≫ η_ F E ▷ (U ⊗ U' ⊗ F) ⊗≫ F ◁ ((E ⊗ U) ◁ rot F b' ≫ b ▷ (F ⊗ U')) ⊗≫
        (F ⊗ U) ◁ ε_ F E ▷ U' ⊗≫ 𝟙 _ := by rw [whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ η_ F E ▷ (U ⊗ U' ⊗ F) ⊗≫ F ◁ b ▷ (U' ⊗ F) ⊗≫
        (F ⊗ U) ◁ (𝟙 (E ⊗ U' ⊗ F) ⊗≫ E ◁ rot F b' ⊗≫ ε_ F E ▷ U' ⊗≫ 𝟙 U') ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]; monoidal
    _ = _ := by rw [← rot_cap, rot]; monoidal

/-- rotating twice is the adjoint mate -/
theorem rot_rot_eq (k : E ⊗ E ⟶ E ⊗ E) :
    letI := MathlibExt.tensorExactPairing F E F E
    letI : HasLeftDual (E ⊗ E) := ⟨F ⊗ F⟩
    rot F (rot F k) = (ᘁk) := by
  letI := MathlibExt.tensorExactPairing F E F E
  letI : HasLeftDual (E ⊗ E) := ⟨F ⊗ F⟩
  rw [leftAdjointMate]
  change _ = (λ_ (F ⊗ F)).inv ≫ (η_ F E ⊗≫ F ◁ η_ F E ▷ E ⊗≫ 𝟙 _) ▷ (F ⊗ F) ≫
    ((F ⊗ F) ◁ k) ▷ (F ⊗ F) ≫ (α_ _ _ _).hom ≫ (F ⊗ F) ◁ (𝟙 _ ⊗≫ E ◁ ε_ F E ▷ F ⊗≫ ε_ F E) ≫
      (ρ_ _).hom
  rw [rot, rot]; monoidal

/-- rotating twice reverses the order -/
theorem rot_rot_comp {f g : E ⊗ E ⟶ E ⊗ E} :
    rot F (rot F f) ≫ rot F (rot F g) = rot F (rot F (g ≫ f)) := by
  letI := MathlibExt.tensorExactPairing F E F E
  letI : HasLeftDual (E ⊗ E) := ⟨F ⊗ F⟩
  rw [rot_rot_eq, rot_rot_eq, rot_rot_eq, comp_leftAdjointMate]

theorem rot_rot_id : rot F (rot F (𝟙 (E ⊗ E))) = 𝟙 (F ⊗ F) := by
  letI := MathlibExt.tensorExactPairing F E F E
  letI : HasLeftDual (E ⊗ E) := ⟨F ⊗ F⟩
  rw [rot_rot_eq]; exact leftAdjointMate_id

end Rot

end

end QOU.OrientedSkein.OS
