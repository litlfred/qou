/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.StandardModel.HyperchargeWittClass

/-!
# Witt classes of order above two in the hypercharge glue: what they see

Bean `qou-h0zz`, epic `qou-n24q`. Follows `HyperchargeWittClass`, which shows that the glued class
`[SU(3)_1 ⊠ SU(2)_1 ⊠ U_1] = [SU(5)_1]` has order two and that no metric-group condition sees the
sign of `Y`. The question here: a Witt class can tell the two orientations of the braiding apart
only if its order exceeds two. Are there such classes in the glue, and what do they fix?

## Results

1. `su3_order_gt_two`, `su2_order_gt_two` — `SU(3)_1 ⊕ SU(3)_1` and `SU(2)_1 ⊕ SU(2)_1` have no
   isotropic element other than `0`, so no Lagrangian: `2[SU(3)_1] ≠ 0` and `2[SU(2)_1] ≠ 0`.
   (In fact `[SU(3)_1]` has order 4 and `[SU(2)_1]` order 8, by the central charge mod 8; only
   "order above two" is proved here.) So the factors *do* see their own orientation.
2. `glue_orientations_iff` — give each factor its own orientation `ε₃, ε₂, ε_Y ∈ {±1}` (the form
   `ε₃·20a² + ε₂·15b² + ε_Y·ℓn²` over 60, `ℓ = 1`). The diagonal `ℤ/6` glues iff
   `ε₃ = ε₂ = ε_Y` and `n = ±5`. The glue uses the order-above-two classes of the factors to
   **align the three orientations**: two relative bits are fixed.
3. What is left free: the common orientation (all three reversed together: `glue_iff` and
   `isotropic_neg_form_iff`), which sends the glued class to `-[SU(5)_1] = [SU(5)_1]`; and the sign
   of the abelian charge `n ↦ -n` (`isotropic_negY_iff`). The orientation reversal `c` of Bring's
   surface (`HyperchargeSignIsBringOrientation`) reverses every factor at once, so it is the
   common orientation, which the order-two glued class cannot see.

## Reading for the sign ledger

The glue fixes the orientation of the hypercharge factor *relative to* colour and isospin (and
colour relative to isospin). It does not fix the overall orientation, and it never sees the
sign of `Y`. So the order-above-two route ends where the order-two one did: one global
orientation bit and the charge sign stay open (`qou-h0zz`). Whether a relative bit here is one of
the bits of `qou-pm7s` (`χ`, `C`) is not settled here.

Named choices as in `HyperchargeWittClass` (level one for `SU(3)` and `SU(2)`, `n = 30 Y`).
Integer arithmetic in `ZMod` only, decided by finite enumeration. No empirical value enters.
-/

namespace QOU.StandardModel.HyperchargeWitt

/-! ## The factors have Witt order above two -/

/-- `SU(3)_1 ⊕ SU(3)_1 = ((ℤ/3)², 20(a² + b²)/60)` has no non-zero isotropic element, so no
Lagrangian (which would have 3 elements): `2[SU(3)_1] ≠ 0`. -/
theorem su3_order_gt_two (x : ZMod 3 × ZMod 3)
    (hx : 20 * ((x.1.val : ZMod 60) ^ 2 + (x.2.val : ZMod 60) ^ 2) = 0) : x = 0 := by
  revert hx; revert x; decide

/-- `SU(2)_1 ⊕ SU(2)_1 = ((ℤ/2)², 15(a² + b²)/60)` has no non-zero isotropic element, so no
Lagrangian (which would have 2 elements): `2[SU(2)_1] ≠ 0`. -/
theorem su2_order_gt_two (x : ZMod 2 × ZMod 2)
    (hx : 15 * ((x.1.val : ZMod 60) ^ 2 + (x.2.val : ZMod 60) ^ 2) = 0) : x = 0 := by
  revert hx; revert x; decide

/-! ## The glue aligns the three orientations -/

/-- The glued form with one orientation per factor: `ε₃·20a² + ε₂·15b² + ε_Y·n²` over 60. -/
def qor (e₃ e₂ eY : Bool) (x : G) : ZMod 60 :=
  (if e₃ then 1 else -1) * (20 * (x.1.val : ZMod 60) ^ 2) +
    (if e₂ then 1 else -1) * (15 * (x.2.1.val : ZMod 60) ^ 2) +
    (if eY then 1 else -1) * (x.2.2.val : ZMod 60) ^ 2

/-- With all three orientations `+` this is `q_1`. -/
theorem qor_true (x : G) : qor true true true x = qf 1 x := by
  simp [qor, qf]

set_option maxRecDepth 100000 in
/-- **The glue aligns the orientations.** The diagonal `ℤ/6` is isotropic iff the three factor
orientations agree and `n = ±5`. -/
theorem glue_orientations_iff (e₃ e₂ eY : Bool) (n : ZMod 30) :
    Isotropic (qor e₃ e₂ eY) (diagFamily n) ↔ (e₃ = e₂ ∧ e₂ = eY) ∧ (n = 5 ∨ n = -5) := by
  unfold Isotropic
  cases e₃ <;> cases e₂ <;> cases eY <;> revert n <;> decide +kernel

/-- Reversing all three factors at once (the common orientation) keeps the glue. -/
theorem glue_common_orientation (n : ZMod 30) :
    Isotropic (qor false false false) (diagFamily n) ↔
      Isotropic (qor true true true) (diagFamily n) := by
  rw [glue_orientations_iff, glue_orientations_iff]; simp

/-- **Every item of the page.** The six elements `j (1, 1, n)` are different, and they are isotropic
for the form with the orientations `ε₃`, `ε₂`, `ε_Y` exactly when these agree and `n = ±5`. For each
of the two factors, the sum of two copies of its form has no isotropic subgroup but `0`, while a
Lagrangian would have `3` or `2` elements: twice the Witt class is not zero, so the order of the
class is greater than two. Reversal of all three orientations keeps the glue. -/
theorem glue_every_item :
    (∀ n, Function.Injective (diagFamily n)) ∧
    (∀ (e₃ e₂ eY : Bool) (n : ZMod 30),
      Isotropic (qor e₃ e₂ eY) (diagFamily n) ↔ (e₃ = e₂ ∧ e₂ = eY) ∧ (n = 5 ∨ n = -5)) ∧
    (Nat.card (ZMod 3 × ZMod 3) = 3 ^ 2 ∧ ∀ L : AddSubgroup (ZMod 3 × ZMod 3),
      (∀ x ∈ L, 20 * ((x.1.val : ZMod 60) ^ 2 + (x.2.val : ZMod 60) ^ 2) = 0) → L = ⊥) ∧
    (Nat.card (ZMod 2 × ZMod 2) = 2 ^ 2 ∧ ∀ L : AddSubgroup (ZMod 2 × ZMod 2),
      (∀ x ∈ L, 15 * ((x.1.val : ZMod 60) ^ 2 + (x.2.val : ZMod 60) ^ 2) = 0) → L = ⊥) ∧
    ∀ (e₃ e₂ eY : Bool) (n : ZMod 30), Isotropic (qor (!e₃) (!e₂) (!eY)) (diagFamily n) ↔
      Isotropic (qor e₃ e₂ eY) (diagFamily n) := by
  refine ⟨diagFamily_injective, glue_orientations_iff, ⟨by simp, fun L hL => ?_⟩,
    ⟨by simp, fun L hL => ?_⟩, fun a b c n => ?_⟩
  · exact (AddSubgroup.eq_bot_iff_forall L).2 fun x hx => su3_order_gt_two x (hL x hx)
  · exact (AddSubgroup.eq_bot_iff_forall L).2 fun x hx => su2_order_gt_two x (hL x hx)
  · rw [glue_orientations_iff, glue_orientations_iff]
    cases a <;> cases b <;> cases c <;> simp

end QOU.StandardModel.HyperchargeWitt
