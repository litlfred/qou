import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Linear.Basic

/-!
# What is joined stays whole: a window of finitely many steps

* `Window.val_eq`: if every step acts on one of two sides only, the value of the window is the tensor product of the two sides.
* `pairState_bijective`: if a pair is made by the cup of `X` and its dual `D`, then the map that sends `u : X ⟶ Y` to the state
  after `u` is a bijection onto the states of `Y ⊗ D`. So the pair records `u` without loss.
* `eq_of_pairState`: the same with an invertible multiple of the cup and an invertible operation on the partner.
-/

set_option autoImplicit false

namespace MathlibExt.KeptPartner

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- A finite sequence of steps on two sides. Each step acts on one side only. -/
inductive Window : C → C → C → C → Type (max u v)
  | nil (X Y : C) : Window X Y X Y
  | left {X Y X' Y' X'' : C} (w : Window X Y X' Y') (f : X' ⟶ X'') : Window X Y X'' Y'
  | right {X Y X' Y' Y'' : C} (w : Window X Y X' Y') (g : Y' ⟶ Y'') : Window X Y X' Y''

namespace Window

/-- The value of the window, step by step on both sides together. -/
def val {X Y X' Y' : C} : Window X Y X' Y' → (X ⊗ Y ⟶ X' ⊗ Y')
  | nil _ _ => 𝟙 _
  | left w f => w.val ≫ f ▷ _
  | right w g => w.val ≫ _ ◁ g

/-- The steps on the first side alone. -/
def fst {X Y X' Y' : C} : Window X Y X' Y' → (X ⟶ X')
  | nil _ _ => 𝟙 _
  | left w f => w.fst ≫ f
  | right w _ => w.fst

/-- The steps on the second side alone. -/
def snd {X Y X' Y' : C} : Window X Y X' Y' → (Y ⟶ Y')
  | nil _ _ => 𝟙 _
  | left w _ => w.snd
  | right w g => w.snd ≫ g

/-- **Sides that do not meet do not act on each other.** -/
theorem val_eq {X Y X' Y' : C} (w : Window X Y X' Y') : w.val = w.fst ⊗ₘ w.snd := by
  induction w with
  | nil => simp [val, fst, snd]
  | left w f ih => rw [val, fst, snd, ih, ← tensorHom_id, tensorHom_comp_tensorHom, Category.comp_id]
  | right w g ih => rw [val, fst, snd, ih, ← id_tensorHom, tensorHom_comp_tensorHom, Category.comp_id]

end Window

/-- The state of a pair made by the cup, after `u` was done to the first strand. -/
def pairState {X D Y : C} [ExactPairing X D] (u : X ⟶ Y) : 𝟙_ C ⟶ Y ⊗ D := η_ X D ≫ u ▷ D

/-- **The pair records what was done to one strand, without loss.** -/
theorem pairState_bijective (X D Y : C) [ExactPairing X D] :
    Function.Bijective (pairState : (X ⟶ Y) → (𝟙_ C ⟶ Y ⊗ D)) := by
  have h : (pairState : (X ⟶ Y) → (𝟙_ C ⟶ Y ⊗ D)) =
      fun u => tensorRightHomEquiv (𝟙_ C) X D Y ((λ_ X).hom ≫ u) := by
    funext u
    simp only [pairState, tensorRightHomEquiv, Equiv.coe_fn_mk, comp_whiskerRight]
    monoidal
  rw [h]
  exact (tensorRightHomEquiv (𝟙_ C) X D Y).bijective.comp ((λ_ X).homFromEquiv (Z := Y)).symm.bijective

/-- **An invertible multiple of the cup is enough, and an invertible operation on the partner loses nothing.** -/
theorem eq_of_pairState {R : Type*} [Semiring R] [Preadditive C] [Linear R C] {X D D' Y : C} [ExactPairing X D]
    {s : R} (hs : IsUnit s) (v : D ≅ D') {u u' : X ⟶ Y}
    (h : (s • η_ X D) ≫ (u ⊗ₘ v.hom) = (s • η_ X D) ≫ (u' ⊗ₘ v.hom)) : u = u' := by
  rw [Linear.smul_comp, Linear.smul_comp] at h
  replace h := hs.smul_left_cancel.mp h
  rw [MonoidalCategory.tensorHom_def, MonoidalCategory.tensorHom_def, ← Category.assoc, ← Category.assoc] at h
  exact (pairState_bijective X D Y).1 ((cancel_mono (Y ◁ v.hom)).mp h)

end MathlibExt.KeptPartner
