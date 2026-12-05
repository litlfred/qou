/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.IntervalCases
import QOU.EightfoldWay.ParabolicPairFamily

/-!
# The indices `N = 9` and `N = 3` as torus-knot labels of a genus: a reading, tested

`ParabolicPairFamily` shows that the α_EM tree and the kaon/pion core are `P_N = [N]_q[N+1]_q`
at `N = 9` and `N = 3`, so each row's open choice is one natural number. This file tests one
uniform rule for both numbers and records what it does and does not fix.

A torus knot `T(p, r)` with `2 ≤ p < r` coprime has Seifert genus `g` with
`2g = (p − 1)(r − 1)`.

1. `torusGenus_four_iff` : the torus knots of genus 4 are exactly `T(2,9)` and `T(3,5)`.
   These are the two knots the α_EM Chern–Simons block puts on Bring's surface (genus 4).
   So that pair is **forced** once one asks for the torus knots of Bring's genus; it is no
   longer a free choice of two knots.
2. `torusGenus_one_iff` : the only torus knot of genus 1 is the trefoil `T(2,3)`. The corpus
   light-quark label `3` (pion clasp labels `(3,3)`, kaon `(3,5)`) is the exponent of `σ³`,
   the trefoil braid.
3. `twoStrand_genus_iff` : the 2-strand torus knot of genus `g` is `T(2, 2g+1)`.
4. `genusIndex_reading` : the rule `N = 2g + 1` (the label of the 2-strand torus knot of the
   sector's genus) gives `P_9` at `g = 4` and `P_3` at `g = 1`.

## Status: Reading, not Derivation

The rule was found with both targets known, so it is post hoc. Two choices stay open and
are not derived here: why the 2-strand knot `T(2,9)` and not `T(3,5)` sets the α_EM index
(`twoStrand_not_unique_at_four` records that both have genus 4), and why the meson sector
has genus 1. What the file does derive is item 1: given genus 4, the knot pair of the
Chern–Simons block is forced.

No measured value, no real number and no transcendental constant appears.

-- Ref: [rolfsen1976] D. Rolfsen, Knots and Links, Publish or Perish 1976, §7.D (genus of T(p,q))
-- Ref: [leitner2026] prop:em-coupling-chern-simons
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.TorusGenusIndexReading

open QOU.EightfoldWay.ParabolicPairFamily
open QOU.StandardModel.AlphaEmParabolicCosetDim (qIntU)

/-- A torus knot type `T(p, r)` in normal form: `2 ≤ p < r`, `gcd(p, r) = 1`. -/
def IsTorusKnot (p r : ℕ) : Prop := 2 ≤ p ∧ p < r ∧ Nat.Coprime p r

/-- `T(p, r)` has Seifert genus `g`: `2g = (p − 1)(r − 1)`. -/
def HasGenus (p r g : ℕ) : Prop := (p - 1) * (r - 1) = 2 * g

/-- **Genus 4:** the torus knots are exactly `T(2,9)` and `T(3,5)`. -/
theorem torusGenus_four_iff (p r : ℕ) :
    (IsTorusKnot p r ∧ HasGenus p r 4) ↔ ((p = 2 ∧ r = 9) ∨ (p = 3 ∧ r = 5)) := by
  constructor
  · rintro ⟨⟨hp, hpr, hcop⟩, hg⟩
    unfold HasGenus at hg
    have hp3 : p ≤ 3 := by
      by_contra h
      push_neg at h
      have h1 : 3 ≤ p - 1 := by omega
      have h2 : 4 ≤ r - 1 := by omega
      have : 3 * 4 ≤ (p - 1) * (r - 1) := Nat.mul_le_mul h1 h2
      omega
    have hr : r ≤ 9 := by
      have h1 : 1 ≤ p - 1 := by omega
      have : 1 * (r - 1) ≤ (p - 1) * (r - 1) := Nat.mul_le_mul_right _ h1
      omega
    interval_cases p <;> interval_cases r <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;>
      refine ⟨⟨by norm_num, by norm_num, by decide⟩, ?_⟩ <;> rfl

/-- **Genus 1:** the only torus knot is the trefoil `T(2,3)`. -/
theorem torusGenus_one_iff (p r : ℕ) :
    (IsTorusKnot p r ∧ HasGenus p r 1) ↔ (p = 2 ∧ r = 3) := by
  constructor
  · rintro ⟨⟨hp, hpr, -⟩, hg⟩
    unfold HasGenus at hg
    have hp2 : p ≤ 2 := by
      by_contra h
      push_neg at h
      have h1 : 2 ≤ p - 1 := by omega
      have h2 : 3 ≤ r - 1 := by omega
      have : 2 * 3 ≤ (p - 1) * (r - 1) := Nat.mul_le_mul h1 h2
      omega
    have hp' : p = 2 := by omega
    subst hp'
    exact ⟨rfl, by omega⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨⟨by norm_num, by norm_num, by decide⟩, rfl⟩

/-- **2-strand torus knots:** `T(2, r)` has genus `g` iff `r = 2g + 1`. -/
theorem twoStrand_genus_iff (r g : ℕ) (hr : 2 < r) :
    HasGenus 2 r g ↔ r = 2 * g + 1 := by
  unfold HasGenus
  constructor <;> intro h <;> omega

/-- At genus 4 the 2-strand knot is not the only torus knot: `T(3,5)` also has genus 4. This is
the choice the reading leaves open for α_EM. -/
theorem twoStrand_not_unique_at_four :
    IsTorusKnot 2 9 ∧ HasGenus 2 9 4 ∧ IsTorusKnot 3 5 ∧ HasGenus 3 5 4 :=
  ⟨((torusGenus_four_iff 2 9).2 (Or.inl ⟨rfl, rfl⟩)).1,
   ((torusGenus_four_iff 2 9).2 (Or.inl ⟨rfl, rfl⟩)).2,
   ((torusGenus_four_iff 3 5).2 (Or.inr ⟨rfl, rfl⟩)).1,
   ((torusGenus_four_iff 3 5).2 (Or.inr ⟨rfl, rfl⟩)).2⟩

/-- The genus rule `N(g) = 2g + 1`. -/
def genusIndex (g : ℕ) : ℕ := 2 * g + 1

/-- **The reading:** `N(4) = 9` gives the α_EM tree `P_9`, and `N(1) = 3` gives the kaon/pion
core `P_3`. Each `N(g)` is the label of the 2-strand torus knot of genus `g`. -/
theorem genusIndex_reading {R : Type*} [CommRing R] (q : Rˣ) :
    HasGenus 2 (genusIndex 4) 4 ∧ HasGenus 2 (genusIndex 1) 1 ∧
    pairProduct q (genusIndex 4) = qIntU q 9 * qIntU q 10 ∧
    pairProduct q (genusIndex 1) = qIntU q 3 * qIntU q 4 := by
  refine ⟨rfl, rfl, rfl, rfl⟩

end QOU.EightfoldWay.TorusGenusIndexReading
