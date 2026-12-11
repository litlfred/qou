import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Monoidal.Preadditive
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

section Jet

/-! ### The connection as the first-order jet of the coaction

Serves `prop:connection-jet-of-coaction`. Let `j : A ⟶ L` be a jet map that kills the unit,
`η ≫ j = 0` (paper: `j` is the projection `A → A⁺ → Λ¹ = A⁺/I`). The *jet connection* of a
coaction is `∇_X = δ_X ≫ (j ▷ X) : X ⟶ L ⊗ X`. Only `jetConnection_eq_sub_unit` needs
whiskering to preserve zero (`MonoidalPreadditive`). -/

/-- The jet connection `∇_X = (j ⊗ 1) ∘ δ_X`. -/
def jetConnection {L X : C} (j : A ⟶ L) (δX : X ⟶ A ⊗ X) : X ⟶ L ⊗ X := δX ≫ (j ▷ X)

/-- **The unit part drops out**: `∇_X = (j ⊗ 1) ∘ (δ_X − η ⊗ 1)`, because `j` kills the unit. -/
theorem jetConnection_eq_sub_unit [MonoidalPreadditive C] {L X : C} (η : 𝟙_ C ⟶ A) (j : A ⟶ L) (hj : η ≫ j = 0)
    (δX : X ⟶ A ⊗ X) :
    jetConnection j δX = (δX - (λ_ X).inv ≫ (η ▷ X)) ≫ (j ▷ X) := by
  unfold jetConnection
  rw [Preadditive.sub_comp, Category.assoc, ← MonoidalCategory.comp_whiskerRight, hj,
    MonoidalPreadditive.zero_whiskerRight, Limits.comp_zero, sub_zero]

/-- **The connection defect is the jet of the coaction defect**:
`Def_∇(f) = (j ⊗ 1) ∘ Def(f)`. -/
theorem connection_defect_eq_jet {L X Y : C} (j : A ⟶ L) (δX : X ⟶ A ⊗ X) (δY : Y ⟶ A ⊗ Y)
    (f : X ⟶ Y) :
    defect L (jetConnection j δX) (jetConnection j δY) f = defect A δX δY f ≫ (j ▷ Y) := by
  unfold defect jetConnection
  rw [Preadditive.sub_comp, Category.assoc, Category.assoc, Category.assoc,
    MonoidalCategory.whisker_exchange]

/-- **The counit kills the defect** (so it lies in `A⁺ ⊗ Y` when `ε ∘ η = 1` and kernels exist): under the counit axiom `(ε ⊗ 1) ∘ δ = λ⁻¹`, the counit
kills every coaction defect. -/
theorem defect_counit {X Y : C} (ε : A ⟶ 𝟙_ C) (δX : X ⟶ A ⊗ X) (δY : Y ⟶ A ⊗ Y)
    (hX : δX ≫ (ε ▷ X) = (λ_ X).inv) (hY : δY ≫ (ε ▷ Y) = (λ_ Y).inv) (f : X ⟶ Y) :
    defect A δX δY f ≫ (ε ▷ Y) = 0 := by
  unfold defect
  have h1 : δX ≫ (A ◁ f) ≫ (ε ▷ Y) = (λ_ X).inv ≫ (𝟙_ C ◁ f) := by
    rw [MonoidalCategory.whisker_exchange, ← Category.assoc, hX]
  have h2 : (f ≫ δY) ≫ (ε ▷ Y) = (λ_ X).inv ≫ (𝟙_ C ◁ f) := by
    rw [Category.assoc, hY, MonoidalCategory.leftUnitor_inv_naturality]
  rw [Preadditive.sub_comp, Category.assoc, h1, h2, sub_self]

/-- **Bundled** (`prop:connection-jet-of-coaction`): the unit part drops out, the connection
defect is the jet of the coaction defect, the coaction defect lies in the kernel of the counit,
and the composition rule holds for connection defects. -/
theorem connection_jet_of_coaction [MonoidalPreadditive C] {L X Y Z : C} (η : 𝟙_ C ⟶ A) (ε : A ⟶ 𝟙_ C) (j : A ⟶ L)
    (hj : η ≫ j = 0) (δX : X ⟶ A ⊗ X) (δY : Y ⟶ A ⊗ Y) (δZ : Z ⟶ A ⊗ Z)
    (hX : δX ≫ (ε ▷ X) = (λ_ X).inv) (hY : δY ≫ (ε ▷ Y) = (λ_ Y).inv)
    (f : X ⟶ Y) (g : Y ⟶ Z) :
    jetConnection j δX = (δX - (λ_ X).inv ≫ (η ▷ X)) ≫ (j ▷ X) ∧
      defect L (jetConnection j δX) (jetConnection j δY) f = defect A δX δY f ≫ (j ▷ Y) ∧
      defect A δX δY f ≫ (ε ▷ Y) = 0 ∧
      defect L (jetConnection j δX) (jetConnection j δZ) (f ≫ g) =
        defect L (jetConnection j δX) (jetConnection j δY) f ≫ (L ◁ g) +
          f ≫ defect L (jetConnection j δY) (jetConnection j δZ) g :=
  ⟨jetConnection_eq_sub_unit η j hj δX, connection_defect_eq_jet j δX δY f,
    defect_counit ε δX δY hX hY f, defect_comp _ _ _ f g⟩

end Jet

end QOU.PreTranscription.T2CoactionDefect
