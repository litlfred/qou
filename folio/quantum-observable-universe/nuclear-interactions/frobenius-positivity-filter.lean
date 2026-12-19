import TwistedFrobeniusHopf.frobenius_positivity_filter
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `prop:frobenius-positivity-filter` — sign rule and count

Sibling Lean file for [`prop:frobenius-positivity-filter`](frobenius-positivity-filter.md).

The count (exactly `2^(A-1)` of the `2^A` sign patterns have odd parity, and
`2^(A-1)` even) is proved in the library file
`lean/TwistedFrobeniusHopf/frobenius_positivity_filter.lean`
(`QOU.ParticleInteractions.parity_odd_card`, `parity_even_card`,
`frobenius_positivity_filter`), which is imported and not edited.

This file adds the step of the narrative proof that the library leaves to
prose: over a strictly ordered commutative ring, a product of non-zero factors
is negative exactly when the number of negative factors is odd
(`prod_neg_iff_odd_negatives`). The package `frobenius_positivity_filter_package`
conjoins the sign rule with the two counts.

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/frobenius-positivity-filter.md
-/

set_option autoImplicit false

namespace QOU.Nuclear.FrobeniusPositivityFilter

open QOU.ParticleInteractions

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The sign bit of a scalar: `1` for a negative value, `0` otherwise. -/
def signBit (x : R) : ZMod 2 := if x < 0 then 1 else 0

theorem zmod2_cases (s : ZMod 2) : s = 0 ∨ s = 1 := by
  fin_cases s <;> simp

/-- **Sign rule.** For non-zero factors `f₁, …, f_A` in a strictly ordered
    commutative ring, `∏ fᵢ < 0` iff an odd number of the `fᵢ` are negative. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/frobenius-positivity-filter-proof.md
theorem prod_neg_iff_odd_negatives :
    ∀ (A : ℕ) (f : Fin A → R), (∀ i, f i ≠ 0) →
      ((∏ i, f i) < 0 ↔ (∑ i, signBit (f i)) = 1) := by
  intro A
  induction A with
  | zero =>
    intro f _
    simp only [Finset.univ_eq_empty, Finset.prod_empty, Finset.sum_empty]
    constructor
    · intro h; exact absurd h (not_lt.mpr zero_le_one)
    · intro h; exact absurd h (by decide)
  | succ n ih =>
    intro f hf
    rw [Fin.prod_univ_succ, Fin.sum_univ_succ]
    have htail := ih (fun i => f i.succ) (fun i => hf i.succ)
    have hP : (∏ i : Fin n, f i.succ) ≠ 0 :=
      Finset.prod_ne_zero_iff.mpr (fun i _ => hf i.succ)
    have h0 := hf 0
    set P := ∏ i : Fin n, f i.succ
    set S := ∑ i : Fin n, signBit (f i.succ)
    unfold signBit
    rcases lt_or_gt_of_ne h0 with hneg | hpos
    · rw [if_pos hneg]
      rcases lt_or_gt_of_ne hP with hPn | hPp
      · have hS : S = 1 := htail.mp hPn
        rw [hS]
        constructor
        · intro h; exact absurd h (not_lt.mpr (mul_pos_of_neg_of_neg hneg hPn).le)
        · intro h; exact absurd h (by decide)
      · have hS : S ≠ 1 := fun h => absurd (htail.mpr h) (not_lt.mpr hPp.le)
        have hS0 : S = 0 := (zmod2_cases S).resolve_right hS
        rw [hS0]
        exact ⟨fun _ => by decide, fun _ => mul_neg_of_neg_of_pos hneg hPp⟩
    · rw [if_neg (not_lt.mpr hpos.le), zero_add]
      constructor
      · intro h
        rcases lt_or_gt_of_ne hP with hPn | hPp
        · exact htail.mp hPn
        · exact absurd h (not_lt.mpr (mul_pos hpos hPp).le)
      · intro h; exact mul_neg_of_pos_of_neg hpos (htail.mpr h)

/-- **Package for `prop:frobenius-positivity-filter`.** For `A ≥ 1`:
    (i) the sign rule (a product of `A` non-zero factors is negative iff its
    sign pattern has odd total parity), so under the sign mechanism the
    excluded configurations are the odd-parity sign patterns; (ii) exactly
    `2^(A-1)` of the `2^A` sign patterns are odd (excluded) and (iii)
    `2^(A-1)` are even (admitted). -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/frobenius-positivity-filter.md
theorem frobenius_positivity_filter_package (A : ℕ) (hA : 1 ≤ A) :
    (∀ f : Fin A → R, (∀ i, f i ≠ 0) →
      ((∏ i, f i) < 0 ↔ (∑ i, signBit (f i)) = 1)) ∧
    (Finset.univ.filter (fun s : Fin A → ZMod 2 => ∑ i, s i = 1)).card = 2 ^ (A - 1) ∧
    (Finset.univ.filter (fun s : Fin A → ZMod 2 => ∑ i, s i = 0)).card = 2 ^ (A - 1) ∧
    Fintype.card (Fin A → ZMod 2) = 2 ^ A :=
  ⟨prod_neg_iff_odd_negatives A, parity_odd_card A hA, parity_even_card A hA,
    by simp [ZMod.card]⟩

end QOU.Nuclear.FrobeniusPositivityFilter
