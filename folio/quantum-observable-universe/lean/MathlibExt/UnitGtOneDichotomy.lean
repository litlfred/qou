/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith

/-!
# Exactly one of a positive unit and its inverse exceeds one

In a strictly ordered commutative ring, if `u * ui = 1`, `0 < u` and `u ≠ 1`, then exactly one
of `u`, `ui` is `> 1`. When `1 < u`, the inverse lies in `(0, 1)` and `u - ui` is
positive. Ring-first: no field, no division.
-/

namespace UnitGtOneDichotomy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A positive element with a two-sided inverse has a positive inverse. -/
theorem inv_pos_of_mul {u ui : R} (h : u * ui = 1) (hu : 0 < u) : 0 < ui := by
  by_contra hn
  push_neg at hn
  have : u * ui ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hu.le hn
  rw [h] at this
  exact absurd this (not_le.mpr one_pos)

/-- If `1 < u` then `ui < 1`. -/
theorem lt_one_of_one_lt {u ui : R} (h : u * ui = 1) (hu : 1 < u) : ui < 1 := by
  have hui : 0 < ui := inv_pos_of_mul h (lt_trans one_pos hu)
  by_contra hn
  push_neg at hn
  nlinarith

/-- If `1 < u` then `0 < ui`. -/
theorem pos_of_one_lt {u ui : R} (h : u * ui = 1) (hu : 1 < u) : 0 < ui :=
  inv_pos_of_mul h (one_pos.trans hu)

/-- If `1 < u` then `0 < u - ui`. -/
theorem sub_pos_of_one_lt {u ui : R} (h : u * ui = 1) (hu : 1 < u) : 0 < u - ui :=
  sub_pos.mpr ((lt_one_of_one_lt h hu).trans hu)

/-- If `1 < u` then `0 < ui < 1`. -/
theorem pos_and_lt_one {u ui : R} (h : u * ui = 1) (hu : 1 < u) : 0 < ui ∧ ui < 1 :=
  ⟨pos_of_one_lt h hu, lt_one_of_one_lt h hu⟩

/-- If `1 < u` then `0 < ui < 1` and `0 < u - ui`. -/
theorem bounds_of_one_lt {u ui : R} (h : u * ui = 1) (hu : 1 < u) :
    0 < ui ∧ ui < 1 ∧ 0 < u - ui :=
  ⟨pos_of_one_lt h hu, lt_one_of_one_lt h hu, sub_pos_of_one_lt h hu⟩

/-- **Dichotomy.** Exactly one of `u` and `ui` exceeds `1`. -/
theorem exactly_one_gt_one {u ui : R} (h : u * ui = 1) (hu : 0 < u) (h1 : u ≠ 1) :
    (1 < u ∧ ¬ 1 < ui) ∨ (1 < ui ∧ ¬ 1 < u) := by
  have hui : 0 < ui := inv_pos_of_mul h hu
  have h' : ui * u = 1 := by rw [mul_comm]; exact h
  rcases lt_or_gt_of_ne h1 with hlt | hgt
  · right
    refine ⟨?_, not_lt.mpr hlt.le⟩
    by_contra hn
    push_neg at hn
    nlinarith
  · left
    exact ⟨hgt, not_lt.mpr (lt_one_of_one_lt h hgt).le⟩

end UnitGtOneDichotomy
