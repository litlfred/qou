/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
import QOU.StandardModel.StandardModelCompletenessAndObstructions

/-!
# SM-36 row 32: the Möbius cumulant of a set function

Generic `[CommRing R]`, no division. For `E : Finset ι → R` the Möbius cumulant of a finite set
`S` is `∑_{T ⊆ S} (-1)^{|S|-|T|} • E T`.  We prove the explicit three-body inclusion–exclusion
form, the bridge to `mobiusThreeBodyCumulant`, vanishing on pairwise-additive set functions for
`|S| = 3`, and the cumulant sum identity `E S = ∑_{T ⊆ S} κ(T)` is NOT proved here.
-/

set_option autoImplicit false

namespace QOU.StandardModel.SmRowsMobiusCumulant

open Finset

variable {R : Type*} [CommRing R] {ι : Type*} [DecidableEq ι]

/-- Möbius cumulant of `S` for the set function `E`. -/
def mobiusCumulant (E : Finset ι → R) (S : Finset ι) : R :=
  ∑ T ∈ S.powerset, ((-1 : ℤ) ^ (S.card - T.card)) • E T

/-- Explicit three-body inclusion–exclusion formula. -/
theorem mobiusCumulant_three (E : Finset ι → R) (a b c : ι)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    mobiusCumulant E {a, b, c}
      = E {a, b, c} - E {a, b} - E {a, c} - E {b, c} + E {a} + E {b} + E {c} - E ∅ := by
  have hb : b ∉ ({c} : Finset ι) := by simpa using hbc
  have ha : a ∉ ({b, c} : Finset ι) := by simp [hab, hac]
  have hcard : ({a, b, c} : Finset ι).card = 3 := by
    rw [Finset.card_insert_of_notMem ha, Finset.card_insert_of_notMem hb]; simp
  have hc : c ∉ (∅ : Finset ι) := by simp
  have e1 : ({c} : Finset ι) = insert c ∅ := rfl
  have hb' : b ∉ (insert c ∅ : Finset ι) := by simpa using hbc
  have ha' : a ∉ (insert b (insert c ∅) : Finset ι) := by simp [hab, hac]
  unfold mobiusCumulant
  rw [hcard]
  have h3 : ({a, b, c} : Finset ι) = insert a (insert b (insert c ∅)) := rfl
  rw [h3]
  simp only [Finset.sum_powerset_insert ha', Finset.sum_powerset_insert hb',
    Finset.sum_powerset_insert hc, Finset.powerset_empty, Finset.sum_singleton]
  have hab' : (insert a (insert b (insert c ∅)) : Finset ι).card = 3 := by
    rw [← h3]; exact hcard
  have k1 : (insert c (∅ : Finset ι)).card = 1 := by simp
  have k2 : (insert b (insert c (∅ : Finset ι))).card = 2 := by
    rw [Finset.card_insert_of_notMem hb', k1]
  have hbc' : b ∉ (∅ : Finset ι) := by simp
  have hac' : a ∉ (insert c (∅ : Finset ι)) := by simp [hac]
  have hab'' : a ∉ (∅ : Finset ι) := by simp
  have k3 : (insert a (insert c (∅ : Finset ι))).card = 2 := by
    rw [Finset.card_insert_of_notMem hac', k1]
  have k4 : (insert a (insert b (∅ : Finset ι))).card = 2 := by
    rw [Finset.card_insert_of_notMem (by simp [hab]), Finset.card_insert_of_notMem hbc']; rfl
  have k5 : (insert a (∅ : Finset ι)).card = 1 := by simp
  have k6 : (insert b (∅ : Finset ι)).card = 1 := by simp
  simp only [Finset.card_empty, k1, k2, k3, k4, k5, k6, hab', Finset.card_insert_of_notMem hc,
    Finset.card_insert_of_notMem hbc']
  simp only [Finset.insert_empty, Nat.reduceSub, zsmul_eq_mul, Int.cast_pow, Int.cast_neg,
    Int.cast_one]
  norm_num
  ring

/-- Bridge to the row-32 three-body cumulant: for distinct `a b c` the Möbius cumulant of
`{a,b,c}` is `mobiusThreeBodyCumulant` applied to the eight values of `E`. -/
theorem mobiusCumulant_three_eq_mobiusThreeBodyCumulant (E : Finset ι → R) (a b c : ι)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    mobiusCumulant E {a, b, c}
      = StandardModelCompletenessAndObstructions.mobiusThreeBodyCumulant
          (E ∅) (E {a}) (E {b}) (E {c}) (E {a, b}) (E {a, c}) (E {b, c}) (E {a, b, c}) := by
  rw [mobiusCumulant_three E a b c hab hac hbc]
  unfold StandardModelCompletenessAndObstructions.mobiusThreeBodyCumulant
  ring

/-- A pairwise-additive set function: constant, one-body and (ordered) two-body terms only. -/
def pairwiseAdditive (c0 : R) (f : ι → R) (g : ι → ι → R) (T : Finset ι) : R :=
  c0 + ∑ i ∈ T, f i + ∑ i ∈ T, ∑ j ∈ T, g i j

/-- The Möbius cumulant of a pairwise-additive set function vanishes on three distinct elements. -/
theorem mobiusCumulant_three_pairwiseAdditive (c0 : R) (f : ι → R) (g : ι → ι → R)
    (a b c : ι) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    mobiusCumulant (pairwiseAdditive c0 f g) {a, b, c} = 0 := by
  rw [mobiusCumulant_three _ a b c hab hac hbc]
  have h1 : a ∉ ({b, c} : Finset ι) := by simp [hab, hac]
  have h2 : b ∉ ({c} : Finset ι) := by simpa using hbc
  have h3 : a ∉ ({b} : Finset ι) := by simpa using hab
  have h4 : a ∉ ({c} : Finset ι) := by simpa using hac
  simp only [pairwiseAdditive, Finset.sum_insert h1, Finset.sum_insert h2, Finset.sum_insert h3,
    Finset.sum_insert h4, Finset.sum_singleton, Finset.sum_empty]
  ring

/-- On a three-element support, the cumulant of a one-body-plus-constant set function
(`E T = c0 + ∑ i ∈ T, f i`) also vanishes. -/
theorem mobiusCumulant_three_oneBody (c0 : R) (f : ι → R)
    (a b c : ι) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    mobiusCumulant (fun T : Finset ι => c0 + ∑ i ∈ T, f i) {a, b, c} = 0 := by
  rw [mobiusCumulant_three _ a b c hab hac hbc]
  have h1 : a ∉ ({b, c} : Finset ι) := by simp [hab, hac]
  have h2 : b ∉ ({c} : Finset ι) := by simpa using hbc
  have h3 : a ∉ ({b} : Finset ι) := by simpa using hab
  have h4 : a ∉ ({c} : Finset ι) := by simpa using hac
  simp only [Finset.sum_insert h1, Finset.sum_insert h2, Finset.sum_insert h3,
    Finset.sum_insert h4, Finset.sum_singleton, Finset.sum_empty]
  ring

/-- A genuine three-body term is isolated: adding `v` on the full triple shifts the cumulant by `v`. -/
theorem mobiusCumulant_three_isolates (c0 : R) (f : ι → R) (g : ι → ι → R) (v : R)
    (a b c : ι) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    mobiusCumulant (fun T : Finset ι =>
        pairwiseAdditive c0 f g T + if T = {a, b, c} then v else 0) {a, b, c} = v := by
  rw [mobiusCumulant_three _ a b c hab hac hbc]
  have h1 : a ∉ ({b, c} : Finset ι) := by simp [hab, hac]
  have h2 : b ∉ ({c} : Finset ι) := by simpa using hbc
  have h3 : a ∉ ({b} : Finset ι) := by simpa using hab
  have h4 : a ∉ ({c} : Finset ι) := by simpa using hac
  have hne : ∀ T : Finset ι, T.card < 3 → T ≠ {a, b, c} := by
    intro T hT hEq
    have : ({a, b, c} : Finset ι).card = 3 := by
      rw [Finset.card_insert_of_notMem h1, Finset.card_insert_of_notMem h2]; simp
    rw [hEq, this] at hT; exact lt_irrefl _ hT
  have e0 := hne ∅ (by simp)
  have e1 := hne {a} (by simp)
  have e2 := hne {b} (by simp)
  have e3 := hne {c} (by simp)
  have e4 := hne {a, b} (by
    rw [Finset.card_insert_of_notMem (by simpa using hab)]; simp)
  have e5 := hne {a, c} (by
    rw [Finset.card_insert_of_notMem (by simpa using hac)]; simp)
  have e6 := hne {b, c} (by
    rw [Finset.card_insert_of_notMem (by simpa using hbc)]; simp)
  simp only [if_neg e0, if_neg e1, if_neg e2, if_neg e3, if_neg e4, if_neg e5, if_neg e6,
    if_true, add_zero, pairwiseAdditive, Finset.sum_insert h1, Finset.sum_insert h2,
    Finset.sum_insert h3, Finset.sum_insert h4, Finset.sum_singleton, Finset.sum_empty]
  ring

end QOU.StandardModel.SmRowsMobiusCumulant
