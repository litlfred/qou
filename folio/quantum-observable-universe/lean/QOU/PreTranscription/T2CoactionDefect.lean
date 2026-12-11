import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Preadditive.Basic
import Mathlib.Tactic.Abel

/-!
# Stage `T2`: the coaction defect of a morphism, and its composition rule

Serves `lem:coaction-defect-composition`.

In a preadditive monoidal category, fix an object `A` and, on each object `X` in play, a
morphism `δ_X : X ⟶ A ⊗ X` (a frame coaction; no axiom on it is used). The **coaction defect**
of `f : X ⟶ Y` is

  `Def(f) = δ_X ≫ (A ◁ f) − f ≫ δ_Y`  (paper: `(1_A ⊗ f) ∘ δ_X − δ_Y ∘ f`),

so `f` is colinear exactly when `Def(f) = 0`. Results:

* `defect_comp` — **the composition rule**: `Def(f ≫ g) = Def(f) ≫ (A ◁ g) + f ≫ Def(g)`;
* `defect_id` — `Def(𝟙) = 0`;
* `defect_comp_of_colinear_left/right` — one colinear factor passes through;
* `colinear_comp` — colinear morphisms compose;
* `defect_comp₃` — the three-step telescoping sum, the pattern of every longer chain.

Only functoriality of whiskering and bilinearity of composition are used: no symmetry,
braiding, counit, coassociativity or linearity over a ring.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2CoactionDefect

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]

variable (A : C)

/-- The coaction defect `Def(f) = δ_X ≫ (A ◁ f) − f ≫ δ_Y`. -/
def defect {X Y : C} (δX : X ⟶ A ⊗ X) (δY : Y ⟶ A ⊗ Y) (f : X ⟶ Y) : X ⟶ A ⊗ Y :=
  δX ≫ (A ◁ f) - f ≫ δY

variable {A}

/-- **The composition rule.** `Def(f ≫ g) = Def(f) ≫ (A ◁ g) + f ≫ Def(g)`. -/
theorem defect_comp {X Y Z : C} (δX : X ⟶ A ⊗ X) (δY : Y ⟶ A ⊗ Y) (δZ : Z ⟶ A ⊗ Z)
    (f : X ⟶ Y) (g : Y ⟶ Z) :
    defect A δX δZ (f ≫ g) = defect A δX δY f ≫ (A ◁ g) + f ≫ defect A δY δZ g := by
  unfold defect
  rw [MonoidalCategory.whiskerLeft_comp, Preadditive.sub_comp, Preadditive.comp_sub,
    Category.assoc, Category.assoc]
  simp only [Category.assoc]
  abel

/-- The identity is colinear. -/
theorem defect_id {X : C} (δX : X ⟶ A ⊗ X) : defect A δX δX (𝟙 X) = 0 := by
  unfold defect
  rw [MonoidalCategory.whiskerLeft_id, Category.comp_id, Category.id_comp, sub_self]

/-- A colinear first factor passes through: `Def(f ≫ g) = f ≫ Def(g)` when `Def(f) = 0`. -/
theorem defect_comp_of_colinear_left {X Y Z : C} (δX : X ⟶ A ⊗ X) (δY : Y ⟶ A ⊗ Y)
    (δZ : Z ⟶ A ⊗ Z) (f : X ⟶ Y) (g : Y ⟶ Z) (hf : defect A δX δY f = 0) :
    defect A δX δZ (f ≫ g) = f ≫ defect A δY δZ g := by
  rw [defect_comp, hf, Limits.zero_comp, zero_add]

/-- A colinear second factor passes through: `Def(f ≫ g) = Def(f) ≫ (A ◁ g)` when
`Def(g) = 0`. -/
theorem defect_comp_of_colinear_right {X Y Z : C} (δX : X ⟶ A ⊗ X) (δY : Y ⟶ A ⊗ Y)
    (δZ : Z ⟶ A ⊗ Z) (f : X ⟶ Y) (g : Y ⟶ Z) (hg : defect A δY δZ g = 0) :
    defect A δX δZ (f ≫ g) = defect A δX δY f ≫ (A ◁ g) := by
  rw [defect_comp, hg, Limits.comp_zero, add_zero]

/-- Colinear morphisms compose. -/
theorem colinear_comp {X Y Z : C} (δX : X ⟶ A ⊗ X) (δY : Y ⟶ A ⊗ Y) (δZ : Z ⟶ A ⊗ Z)
    (f : X ⟶ Y) (g : Y ⟶ Z) (hf : defect A δX δY f = 0) (hg : defect A δY δZ g = 0) :
    defect A δX δZ (f ≫ g) = 0 := by
  rw [defect_comp_of_colinear_left δX δY δZ f g hf, hg, Limits.comp_zero]

/-- **Telescoping, three factors.** Each factor contributes its own defect, preceded by the
factors before it and followed by the whiskered factors after it. -/
theorem defect_comp₃ {W X Y Z : C} (δW : W ⟶ A ⊗ W) (δX : X ⟶ A ⊗ X) (δY : Y ⟶ A ⊗ Y)
    (δZ : Z ⟶ A ⊗ Z) (f : W ⟶ X) (g : X ⟶ Y) (h : Y ⟶ Z) :
    defect A δW δZ (f ≫ g ≫ h) =
      defect A δW δX f ≫ (A ◁ (g ≫ h)) + f ≫ defect A δX δY g ≫ (A ◁ h) +
        f ≫ g ≫ defect A δY δZ h := by
  rw [defect_comp δW δX δZ f (g ≫ h), defect_comp δX δY δZ g h, Preadditive.comp_add,
    add_assoc]

/-- **Bundled** (`lem:coaction-defect-composition`). -/
theorem coaction_defect_composition {W X Y Z : C} (δW : W ⟶ A ⊗ W) (δX : X ⟶ A ⊗ X)
    (δY : Y ⟶ A ⊗ Y) (δZ : Z ⟶ A ⊗ Z) (f : W ⟶ X) (g : X ⟶ Y) (h : Y ⟶ Z) :
    defect A δW δY (f ≫ g) = defect A δW δX f ≫ (A ◁ g) + f ≫ defect A δX δY g ∧
      defect A δW δW (𝟙 W) = 0 ∧
      (defect A δW δX f = 0 → defect A δW δY (f ≫ g) = f ≫ defect A δX δY g) ∧
      (defect A δX δY g = 0 → defect A δW δY (f ≫ g) = defect A δW δX f ≫ (A ◁ g)) ∧
      (defect A δW δX f = 0 → defect A δX δY g = 0 → defect A δW δY (f ≫ g) = 0) ∧
      defect A δW δZ (f ≫ g ≫ h) =
        defect A δW δX f ≫ (A ◁ (g ≫ h)) + f ≫ defect A δX δY g ≫ (A ◁ h) +
          f ≫ g ≫ defect A δY δZ h :=
  ⟨defect_comp δW δX δY f g, defect_id δW, defect_comp_of_colinear_left δW δX δY f g,
    defect_comp_of_colinear_right δW δX δY f g, colinear_comp δW δX δY f g,
    defect_comp₃ δW δX δY δZ f g h⟩

end QOU.PreTranscription.T2CoactionDefect
