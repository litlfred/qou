/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Monoidal.Rigid.Braided
import MathlibExt.CategoryTheory.PairingTrace
import MathlibExt.Ribbon

/-!
# A process and its dual have the same trace

Let `Y` be a dual of `X` in a braided monoidal category. The dual of a process `f : X ⟶ X` is the process
`dualMap f : Y ⟶ Y`, the same picture turned by half a turn.

* `pairTr_dualMap`: the closed loop of `f` on `X` and the closed loop of `f`'s dual on `Y` are the same number.
* `loop`: the loop with one turn of time, `loop X Y f = pairTr X Y (T_X ≫ f)`.
* `loop_dualMap`: if the dual keeps the time of `X`, that is `T_Y = (T_X)^∨`, the loops of `f` and of its dual agree.
* `scalar_time`: if `T_X = s • id` and the dual keeps time, then `T_Y = s • id`, with the same `s` and not its inverse.

* `reversedTime`: with every crossing reversed, the inverse `T⁻¹` is again a time (pair rule, naturality).
* `mirror_crossing`, `mirror_time`: the mirror of a crossing, and the mirror of a turn, read with the reversed crossings
  and the reversed time, are the crossing and the turn themselves.

No number is inverted and the parameter of the braiding is not changed: the loops of a process and of its dual are read
in the same category. The mirror picture is read in the category with reversed crossings; that this category is the
original one at `q⁻¹` needs a parameter `q` and is a statement about the transcribed category
(`QOU.StandardModel.AntiparticleDual.massDual_eq_mirror_at_inverse`).
-/

set_option autoImplicit false

namespace MathlibExt.DualTrace

open CategoryTheory MonoidalCategory MathlibExt.PairingTrace

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The dual of `f : X ⟶ X` on a chosen dual `Y` of `X`. -/
def dualMap (X Y : C) [ExactPairing X Y] (f : X ⟶ X) : Y ⟶ Y :=
  letI : HasRightDual X := ⟨Y⟩
  rightAdjointMate f

theorem coev_dualMap (X Y : C) [ExactPairing X Y] (f : X ⟶ X) :
    η_ X Y ≫ X ◁ dualMap X Y f = η_ X Y ≫ f ▷ Y :=
  letI : HasRightDual X := ⟨Y⟩
  coevaluation_comp_rightAdjointMate f

theorem dualMap_id (X Y : C) [ExactPairing X Y] : dualMap X Y (𝟙 X) = 𝟙 Y :=
  letI : HasRightDual X := ⟨Y⟩
  rightAdjointMate_id

/-- Taking duals reverses the order of a composite. -/
theorem dualMap_comp (X Y : C) [ExactPairing X Y] (f g : X ⟶ X) :
    dualMap X Y (f ≫ g) = dualMap X Y g ≫ dualMap X Y f :=
  letI : HasRightDual X := ⟨Y⟩
  comp_rightAdjointMate

variable [BraidedCategory C]

/-- **A process and its dual have the same loop.** The dual `Y` of `X` has dual `X` through the braiding. -/
theorem pairTr_dualMap (X Y : C) [ExactPairing X Y] (f : X ⟶ X) :
    letI : ExactPairing Y X := BraidedCategory.exactPairing_swap X Y
    pairTr Y X (dualMap X Y f) = pairTr X Y f := by
  let : ExactPairing Y X := BraidedCategory.exactPairing_swap X Y
  change (η_ X Y ≫ (β_ Y X).inv) ≫ dualMap X Y f ▷ X ≫ (β_ Y X).hom ≫ (β_ X Y).hom ≫ ε_ X Y
    = η_ X Y ≫ f ▷ Y ≫ (β_ X Y).hom ≫ ε_ X Y
  rw [BraidedCategory.braiding_naturality_left_assoc, Category.assoc, Iso.inv_hom_id_assoc,
    ← Category.assoc, coev_dualMap, Category.assoc]

variable [BalancedCategory C]

local notation "T" => BalancedCategory.twist

/-- The loop of `f` with one turn of time. -/
def loop (X Y : C) [ExactPairing X Y] (f : X ⟶ X) : 𝟙_ C ⟶ 𝟙_ C := pairTr X Y (T X ≫ f)

/-- **Particle and antiparticle have the same loop** at the same parameter, when the antiparticle keeps the time of its
particle. -/
theorem loop_dualMap (X Y : C) [ExactPairing X Y] (hT : T Y = dualMap X Y (T X)) (f : X ⟶ X) :
    letI : ExactPairing Y X := BraidedCategory.exactPairing_swap X Y
    loop Y X (dualMap X Y f) = loop X Y f := by
  let : ExactPairing Y X := BraidedCategory.exactPairing_swap X Y
  unfold loop
  rw [hT, ← dualMap_comp, ← BalancedCategory.twist_naturality]
  exact pairTr_dualMap X Y _

/-- If one turn of `X` is the scalar `s`, one turn of its antiparticle is the same `s`. -/
theorem scalar_time {R : Type*} [CommRing R] [Preadditive C] [Linear R C] [MonoidalPreadditive C]
    [MonoidalLinear R C] (X Y : C) [ExactPairing X Y] (hT : T Y = dualMap X Y (T X)) (s : R)
    (hs : T X = s • 𝟙 X) : T Y = s • 𝟙 Y := by
  have h : dualMap X Y (s • 𝟙 X) = s • dualMap X Y (𝟙 X) := by simp [dualMap, rightAdjointMate]
  rw [hT, hs, h, dualMap_id]

/-! ### The mirror picture -/

/-- The inverse time of a pair, written with the reversed crossings. -/
theorem inv_twist_tensor (X Y : C) :
    inv (T (X ⊗ Y)) = (β_ Y X).inv ≫ (β_ X Y).inv ≫ (inv (T X) ⊗ₘ inv (T Y)) := by
  refine IsIso.inv_eq_of_hom_inv_id ?_
  rw [← Category.assoc, BalancedCategory.twist_naturality, Category.assoc, ← Category.assoc (T (Y ⊗ X)),
    BalancedCategory.twist_naturality, Category.assoc, BalancedCategory.twist_tensor]
  simp

/-- Reversing every crossing turns the time `T` into the time `T⁻¹`: the inverse twist is a twist for the reversed
braiding. -/
@[instance_reducible]
noncomputable def reversedTime (D : Type u) [Category.{v} D] [MonoidalCategory D] [BraidedCategory D] [BalancedCategory D] :
    @BalancedCategory D _ _ (reverseBraiding D) :=
  @BalancedCategory.mk D _ _ (reverseBraiding D) (fun X => inv (BalancedCategory.twist X))
    (fun _ => inferInstance)
    (by
      refine IsIso.inv_eq_of_hom_inv_id ?_
      rw [Category.comp_id]; exact BalancedCategory.twist_unit)
    (fun {X Y} f => by
      rw [IsIso.inv_comp_eq, ← Category.assoc, IsIso.eq_comp_inv, BalancedCategory.twist_naturality])
    (fun X Y => inv_twist_tensor X Y)

/-- The mirror of a crossing, read with the reversed crossings, is the crossing. -/
theorem mirror_crossing (C : Type u) [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] (X Y : C) :
    (@BraidedCategory.braiding C _ _ (reverseBraiding C) Y X).inv = (β_ X Y).hom := rfl

/-- The mirror of a turn, read with the reversed time, is the turn. -/
theorem mirror_time (X : C) :
    inv (@BalancedCategory.twist C _ _ (reverseBraiding C) (reversedTime C) X) = T X := by
  refine IsIso.inv_eq_of_hom_inv_id ?_
  exact IsIso.inv_hom_id (T X)

end MathlibExt.DualTrace
