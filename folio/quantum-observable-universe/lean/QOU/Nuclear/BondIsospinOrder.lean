/-
Copyright (c) 2026 QOU contributors. Released under CC BY 4.0.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.Ring.Defs

/-!
# The bond between two nucleons with equal weight on the inner channels

`TwoNucleonBondCompression` gives the bond `e = q - σ` between two nucleon doublets for each pair
of inner channels.  After division by the norms the four values are `d, 0, 0, d * u` for isospin
`0` and `0, d * u, d * u, d * (d ^ 2 - 2) * u ^ 2` for isospin `1`, where `d` is the loop value and
`u * (d ^ 2 - 1) = 1`.  This file sums them with equal weight.  The equal weight is an input.

`sum_zero`, `sum_one` give four times the mean; `order` compares them.  `pair_sum` counts the pairs
of `N` neutrons and `Z` protons when a pair of like nucleons has value `a` and an unlike one
`a + b`.
-/

namespace QOU.Nuclear.BondIsospinOrder

section Ring

variable {R : Type*} [CommRing R]

/-- Four times the mean value for isospin `0`. -/
def sumZero (d u : R) : R := d + 0 + 0 + d * u

/-- Four times the mean value for isospin `1`. -/
def sumOne (d u : R) : R := 0 + d * u + d * u + d * (d ^ 2 - 2) * u ^ 2

theorem sum_zero (d u : R) (h : u * (d ^ 2 - 1) = 1) : sumZero d u = d ^ 3 * u := by
  unfold sumZero; linear_combination -d * h

theorem sum_one (d u : R) (h : u * (d ^ 2 - 1) = 1) :
    sumOne d u = d * (3 * d ^ 2 - 4) * u ^ 2 := by
  unfold sumOne; linear_combination -2 * d * u * h

theorem order (d u : R) (h : u * (d ^ 2 - 1) = 1) :
    sumZero d u - sumOne d u = d * ((d ^ 2 - 2) * u) ^ 2 := by
  rw [sum_zero d u h, sum_one d u h]; linear_combination -d ^ 3 * u * h

/-- Twice the number of like pairs times `a`, plus twice the number of unlike pairs times `a + b`,
splits into a part in `A = N + Z` and a part in `N - Z`. -/
theorem pair_sum (a b N Z : R) :
    2 * (a * (N * (N - 1) + Z * (Z - 1)) + (a + b) * (2 * (N * Z)))
      = (2 * a + b) * (N + Z) ^ 2 - 2 * a * (N + Z) - b * (N - Z) ^ 2 := by
  ring

end Ring

/-- The bond is never larger for isospin `1`. -/
theorem sumOne_le_sumZero {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (d u : R) (h : u * (d ^ 2 - 1) = 1) (hd : 0 ≤ d) : sumOne d u ≤ sumZero d u := by
  have := order d u h
  have h2 : 0 ≤ d * ((d ^ 2 - 2) * u) ^ 2 := mul_nonneg hd (sq_nonneg _)
  exact sub_nonneg.mp (this ▸ h2)

end QOU.Nuclear.BondIsospinOrder
