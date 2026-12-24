/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The best product state of a tetrahedron at a given isospin

Give each of four sites an isospin direction, a unit vector `n_i`. For bonds that do not single out a direction of
isospin, a pair of sites contributes in proportion to `gap n_i n_j = 1 - n_i · n_j`, and the weight of total isospin 0 on
the tetrahedron is `1/24` of `singlet = Σ (1 - n_a·n_b)(1 - n_c·n_d)`, the sum over the three ways to split four sites
into two pairs.

Let `S = n₁ + n₂ + n₃ + n₄`. Then

* `two_mul_gaps`: `2 Σ_{i<j} (1 - n_i·n_j) = 16 - |S|²`, so the pair part depends on `S` alone;
* `singlet_le`: `32 · singlet ≤ (16 - |S|²)²`;
* `singlet_canted`: equality holds when the sites come in two equal pairs, `n₁ = n₂` and `n₃ = n₄`.

So for a given `S` the state with two directions is the best one for both parts together. With `|S|² = 16 x²`,
`x = |N - Z|/A`, the pair part falls as `1 - x²` and the weight of isospin 0 as `(1 - x²)²`.

Not proved here: that these expressions are the expectation values in a product state.
-/

set_option autoImplicit false

namespace QOU.Nuclear.CantedIsospinTetrahedron

/-- A direction in isospin space, by its three components. -/
structure Dir (R : Type*) where
  x : R
  y : R
  z : R

section ring

variable {R : Type*} [CommRing R]

/-- The scalar product. -/
def dot (a b : Dir R) : R := a.x * b.x + a.y * b.y + a.z * b.z

/-- What an unlike pair contributes, `1 - a·b`. -/
def gap (a b : Dir R) : R := 1 - dot a b

/-- The square of `a + b + c + d`. -/
def totalSq (a b c d : Dir R) : R :=
  (a.x + b.x + c.x + d.x) ^ 2 + (a.y + b.y + c.y + d.y) ^ 2 + (a.z + b.z + c.z + d.z) ^ 2

/-- Twenty-four times the weight of total isospin 0. -/
def singlet (a b c d : Dir R) : R :=
  gap a b * gap c d + gap a c * gap b d + gap a d * gap b c

theorem two_mul_gaps {a b c d : Dir R} (ha : dot a a = 1) (hb : dot b b = 1) (hc : dot c c = 1)
    (hd : dot d d = 1) :
    2 * ((gap a b + gap c d) + (gap a c + gap b d) + (gap a d + gap b c))
      = 16 - totalSq a b c d := by
  simp only [gap, dot, totalSq] at *
  linear_combination ha + hb + hc + hd

/-- Two directions, each on two sites. -/
theorem singlet_canted {a b : Dir R} (ha : dot a a = 1) (hb : dot b b = 1) :
    32 * singlet a a b b = (16 - totalSq a a b b) ^ 2 := by
  have h : 16 - totalSq a a b b = 8 * gap a b := by
    simp only [gap, dot, totalSq] at *
    linear_combination -4 * ha - 4 * hb
  have h0 : gap a a = 0 := by simp [gap, ha]
  rw [h, singlet, h0]
  ring

end ring

section order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `|a - b|² ≥ 0` for unit vectors. -/
theorem gap_nonneg {a b : Dir R} (ha : dot a a = 1) (hb : dot b b = 1) : 0 ≤ gap a b := by
  have h : 0 ≤ (a.x - b.x) ^ 2 + (a.y - b.y) ^ 2 + (a.z - b.z) ^ 2 := by positivity
  simp only [gap, dot] at *
  linarith

/-- `|a + b - c - d|² ≥ 0`: one opposite pair never exceeds the other two together. -/
theorem gap_triangle {a b c d : Dir R} (ha : dot a a = 1) (hb : dot b b = 1) (hc : dot c c = 1)
    (hd : dot d d = 1) :
    gap a b + gap c d ≤ (gap a c + gap b d) + (gap a d + gap b c) := by
  have h : 0 ≤ (a.x + b.x - c.x - d.x) ^ 2 + (a.y + b.y - c.y - d.y) ^ 2
      + (a.z + b.z - c.z - d.z) ^ 2 := by positivity
  simp only [gap, dot] at *
  linarith

/-- **Bound.** At given total `S`, the weight of isospin 0 is at most that of the two-direction state. -/
theorem singlet_le {a b c d : Dir R} (ha : dot a a = 1) (hb : dot b b = 1) (hc : dot c c = 1)
    (hd : dot d d = 1) : 32 * singlet a b c d ≤ (16 - totalSq a b c d) ^ 2 := by
  have t₁ := gap_triangle ha hb hc hd
  have t₂ := gap_triangle ha hc hb hd
  have t₃ := gap_triangle ha hd hb hc
  have comm : ∀ u v : Dir R, gap u v = gap v u := fun u v => by simp only [gap, dot]; ring
  rw [comm c b] at t₂
  rw [comm d c, comm d b] at t₃
  have p₁ := add_nonneg (gap_nonneg ha hb) (gap_nonneg hc hd)
  have p₂ := add_nonneg (gap_nonneg ha hc) (gap_nonneg hb hd)
  have p₃ := add_nonneg (gap_nonneg ha hd) (gap_nonneg hb hc)
  rw [← two_mul_gaps ha hb hc hd, singlet]
  have q₁ := mul_nonneg p₁ (sub_nonneg.2 t₁)
  have q₂ := mul_nonneg p₂ (sub_nonneg.2 t₂)
  have q₃ := mul_nonneg p₃ (sub_nonneg.2 t₃)
  have r₁ := sq_nonneg (gap a b - gap c d)
  have r₂ := sq_nonneg (gap a c - gap b d)
  have r₃ := sq_nonneg (gap a d - gap b c)
  linarith

end order

end QOU.Nuclear.CantedIsospinTetrahedron
