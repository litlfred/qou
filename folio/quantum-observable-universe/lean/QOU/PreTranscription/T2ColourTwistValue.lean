import QOU.PreTranscription.T0TwistJetOrders
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Linear.Basic

/-!
# Stage `T2`: the colour-fundamental twist value as a Conditional class (no instance)

Row N30 (meson) reduces, by `T0TwistJetOrders.mono_on_singlet`, to one datum: the twist of the
colour fundamental `W` and of its dual `W'`. With `q = t^3` the corpus value `θ_W = q^(8/3)` is
`t^8`. This file states that datum as a **Conditional class** (`ColourTwistValue`, no instance:
nothing here proves the value) and proves the meson consequence from it: on every singlet map
`f : W ⊗ W' ⟶ 𝟙`, `t^16 • (M_{W,W'} ≫ f) = f`, i.e. the monodromy acts by `t^{-16} = q^{-16/3}`.
Scope (a), nothing wired. No `sorry`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2ColourTwistValue

open CategoryTheory MonoidalCategory BraidedCategory
open QOU.PreTranscription.T0FullTwist QOU.PreTranscription.T0TwistJetOrders

universe v u

variable {R : Type*} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]

/-- **Conditional class (no instance).** The twist acts on the colour fundamental `W` and its dual
`W'` by the scalar `t^8` (`t^3 = q`, so `t^8 = q^(8/3)`). -/
class ColourTwistValue (T : Twist C) (W W' : C) (t : R) : Prop where
  twist_W : T.θ.hom.app W = t ^ 8 • 𝟙 W
  twist_W' : T.θ.hom.app W' = t ^ 8 • 𝟙 W'

theorem inv_scaled (T : Twist C) (W : C) (t : R) (h : T.θ.hom.app W = t ^ 8 • 𝟙 W) :
    t ^ 8 • T.θ.inv.app W = 𝟙 W := by
  have := T.θ.hom_inv_id_app W
  rw [h, Linear.smul_comp, Category.id_comp] at this
  exact this

/-- **Meson singlet reduction (N30), conditional on `ColourTwistValue`.** -/
theorem meson_singlet_scalar (T : Twist C) (W W' : C) (t : R) [ColourTwistValue T W W' t]
    (f : W ⊗ W' ⟶ 𝟙_ C) : t ^ 16 • (mono W W' ≫ f) = f := by
  have hW := inv_scaled T W t ColourTwistValue.twist_W
  have hW' := inv_scaled T W' t ColourTwistValue.twist_W'
  rw [mono_on_singlet T f, tensorHom_def, Category.assoc]
  have key : t ^ 16 • ((T.θ.inv.app W ▷ W') ≫ (W ◁ T.θ.inv.app W'))
      = (𝟙 (W ⊗ W')) := by
    have e1 : t ^ 8 • (T.θ.inv.app W ▷ W') = 𝟙 (W ⊗ W') := by
      rw [← MonoidalLinear.smul_whiskerRight, hW]; simp
    have e2 : t ^ 8 • (W ◁ T.θ.inv.app W') = 𝟙 (W ⊗ W') := by
      rw [← MonoidalLinear.whiskerLeft_smul, hW']; simp
    have : t ^ 16 = t ^ 8 * t ^ 8 := by ring
    rw [this, mul_smul, Linear.comp_smul, Linear.smul_comp, e1, e2]
    simp
  calc t ^ 16 • (((T.θ.inv.app W ▷ W') ≫ (W ◁ T.θ.inv.app W')) ≫ f)
      = (t ^ 16 • ((T.θ.inv.app W ▷ W') ≫ (W ◁ T.θ.inv.app W'))) ≫ f := by rw [Linear.smul_comp]
    _ = f := by rw [key, Category.id_comp]

end QOU.PreTranscription.T2ColourTwistValue
