-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# The fraction field of a linearly ordered commutative ring is a linearly ordered field

A linearly ordered commutative ring `𝕜` with strict order is a domain. Its fraction field has one
order that extends the order of `𝕜`: a fraction `a / b` is nonnegative when `0 ≤ a * b`. So a
statement about signs of polynomial expressions that holds over every linearly ordered field holds
over every such ring.

## What is a DEFINITION here

* `FractionOrder.linearOrder` — the order on `FractionRing 𝕜`, a scoped instance.

## What is a THEOREM here

* `FractionOrder.isStrictOrderedRing` — it makes the fraction field an ordered field.
* `FractionOrder.algebraMap_strictMono` — `𝕜` embeds with its order.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.FractionOrder

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

local notation "K" => FractionRing 𝕜
local notation "ι" => algebraMap 𝕜 (FractionRing 𝕜)

lemma exists_frac (x : K) : ∃ a b : 𝕜, 0 < b ∧ x * ι b = ι a := by
  obtain ⟨⟨a, b⟩, h⟩ := IsLocalization.surj (nonZeroDivisors 𝕜) x
  have hb : (b : 𝕜) ≠ 0 := nonZeroDivisors.ne_zero b.2
  rcases lt_or_gt_of_ne hb with h0 | h0
  · refine ⟨-a, -b, neg_pos.2 h0, ?_⟩
    simp only at h
    rw [map_neg, map_neg, mul_neg, h]
  · exact ⟨a, b, h0, h⟩

/-- A fraction is nonnegative when it has a nonnegative numerator over a positive denominator. -/
def Nonneg (x : K) : Prop := ∃ a b : 𝕜, 0 ≤ a ∧ 0 < b ∧ x * ι b = ι a

/-- The sign does not depend on the fraction. -/
lemma nonneg_iff {x : K} {a b : 𝕜} (hb : 0 < b) (h : x * ι b = ι a) : Nonneg x ↔ 0 ≤ a := by
  refine ⟨?_, fun ha => ⟨a, b, ha, hb, h⟩⟩
  rintro ⟨a', b', ha', hb', h'⟩
  have e : a * b' = a' * b := by
    apply IsFractionRing.injective 𝕜 K
    rw [map_mul, map_mul, ← h, ← h']; ring
  exact nonneg_of_mul_nonneg_left (e ▸ mul_nonneg ha' hb.le) hb'

lemma nonneg_add {x y : K} (hx : Nonneg x) (hy : Nonneg y) : Nonneg (x + y) := by
  obtain ⟨a, b, ha, hb, h⟩ := hx
  obtain ⟨c, d, hc, hd, h'⟩ := hy
  refine ⟨a * d + c * b, b * d, add_nonneg (mul_nonneg ha hd.le) (mul_nonneg hc hb.le),
    mul_pos hb hd, ?_⟩
  rw [map_add, map_mul, map_mul, map_mul, ← h, ← h']; ring

lemma nonneg_mul {x y : K} (hx : Nonneg x) (hy : Nonneg y) : Nonneg (x * y) := by
  obtain ⟨a, b, ha, hb, h⟩ := hx
  obtain ⟨c, d, hc, hd, h'⟩ := hy
  refine ⟨a * c, b * d, mul_nonneg ha hc, mul_pos hb hd, ?_⟩
  rw [map_mul, map_mul, ← h, ← h']; ring

lemma nonneg_or (x : K) : Nonneg x ∨ Nonneg (-x) := by
  obtain ⟨a, b, hb, h⟩ := exists_frac x
  rcases le_total 0 a with ha | ha
  · exact Or.inl ⟨a, b, ha, hb, h⟩
  · exact Or.inr ⟨-a, b, neg_nonneg.2 ha, hb, by rw [neg_mul, h, map_neg]⟩

lemma eq_zero_of_nonneg {x : K} (hx : Nonneg x) (hx' : Nonneg (-x)) : x = 0 := by
  obtain ⟨a, b, hb, h⟩ := exists_frac x
  have h1 := (nonneg_iff hb h).1 hx
  have h2 := (nonneg_iff hb (by rw [neg_mul, h, map_neg])).1 hx'
  have ha : a = 0 := le_antisymm (neg_nonneg.1 h2) h1
  rw [ha, map_zero] at h
  exact (mul_eq_zero.1 h).resolve_right fun e =>
    hb.ne' (IsFractionRing.injective 𝕜 K (by rw [e, map_zero]))

/-- The sign of a fraction, read from a numerator and a denominator. -/
lemma nonneg_iff_sec (x : K) : 0 ≤ (IsLocalization.sec (nonZeroDivisors 𝕜) x).1 *
    ((IsLocalization.sec (nonZeroDivisors 𝕜) x).2 : 𝕜) ↔ Nonneg x := by
  have h := IsLocalization.sec_spec (nonZeroDivisors 𝕜) x
  have hb := nonZeroDivisors.ne_zero (IsLocalization.sec (nonZeroDivisors 𝕜) x).2.2
  refine (nonneg_iff (mul_self_pos.2 hb) ?_).symm
  rw [map_mul, map_mul, ← mul_assoc, h]

/-- **The order of the fraction field.** -/
noncomputable scoped instance linearOrder : LinearOrder K where
  le x y := Nonneg (y - x)
  le_refl x := ⟨0, 1, le_rfl, one_pos, by simp⟩
  le_trans x y z h h' := by
    have := nonneg_add h h'
    rwa [show y - x + (z - y) = z - x by ring] at this
  le_antisymm x y h h' := by
    have := eq_zero_of_nonneg h (by rwa [neg_sub])
    exact (sub_eq_zero.1 this).symm
  le_total x y := by
    have := nonneg_or (y - x)
    rwa [neg_sub] at this
  toDecidableLE x y := decidable_of_iff _ (nonneg_iff_sec (y - x))

lemma le_def (x y : K) : x ≤ y ↔ Nonneg (y - x) := Iff.rfl

/-- **The fraction field is an ordered field.** -/
scoped instance isStrictOrderedRing : IsStrictOrderedRing K :=
  haveI : IsOrderedAddMonoid K :=
    { add_le_add_left := fun x y h z => by
        rw [le_def] at h ⊢; rwa [add_sub_add_right_eq_sub] }
  haveI : ZeroLEOneClass K := ⟨(le_def _ _).2 ⟨1, 1, zero_le_one, one_pos, by simp⟩⟩
  IsStrictOrderedRing.of_mul_pos fun x y hx hy => by
    refine lt_of_le_of_ne ?_ (mul_ne_zero hx.ne' hy.ne').symm
    have h1 := (le_def _ _).1 hx.le
    have h2 := (le_def _ _).1 hy.le
    rw [sub_zero] at h1 h2
    rw [le_def, sub_zero]; exact nonneg_mul h1 h2

variable (𝕜) in
/-- **The ring embeds with its order.** -/
theorem algebraMap_strictMono : StrictMono ι := by
  have hm : Monotone ι := fun a b h => (le_def _ _).2
    ⟨b - a, 1, sub_nonneg.2 h, one_pos, by rw [map_one, mul_one, map_sub]⟩
  exact hm.strictMono_of_injective (IsFractionRing.injective 𝕜 K)

end QOU.MathlibExt.PL.FractionOrder
