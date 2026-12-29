/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Fintype.Basic

set_option autoImplicit false

/-!
# Bring's curve in the coordinates of a cyclic permutation

Let `z⁴ + z³ + z² + z + 1 = 0`. The cyclic permutation of the five coordinates of `ℙ⁴` is diagonal in the coordinates `u₀, …, u₄` of
`cyc z`. On Bring's curve `u₀ = 0`, `u₁ u₄ + u₂ u₃ = 0` and `u₁² u₃ + u₂² u₁ + u₃² u₄ + u₄² u₂ = 0`, up to the factors `2` and `3`.

* `quotients_eq`: four formulas for the function `u₁² / (u₃ u₄)`, over any commutative ring. Its only pole is at `[1 : 0 : 0 : 0]`.
* `fibre`: the points at which this function has a given value, over any integral domain. A domain is needed: the statement says that
  one of several factors is zero.
-/

namespace BringCyclicCoordinates

variable {k : Type*} [CommRing k]

/-- The coordinates in which the cyclic permutation of the five coordinates of `ℙ⁴` is diagonal, up to a factor `5`; `z` is a fifth
root of unity. -/
def cyc (z : k) (v : Fin 5 → k) : Fin 5 → k
  | 0 => v 0 + v 1 + v 2 + v 3 + v 4
  | 1 => v 0 + v 1 * z ^ 4 + v 2 * z ^ 3 + v 3 * z ^ 2 + v 4 * z
  | 2 => v 0 + v 1 * z ^ 3 + v 2 * z + v 3 * z ^ 4 + v 4 * z ^ 2
  | 3 => v 0 + v 1 * z ^ 2 + v 2 * z ^ 4 + v 3 * z + v 4 * z ^ 3
  | 4 => v 0 + v 1 * z + v 2 * z ^ 2 + v 3 * z ^ 3 + v 4 * z ^ 4

theorem cyc_smul (z c : k) (v : Fin 5 → k) (i : Fin 5) : cyc z (c • v) i = c * cyc z v i := by
  fin_cases i <;> simp only [cyc, Pi.smul_apply, smul_eq_mul, Fin.isValue] <;> ring

section relations

variable {z : k} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0) {v : Fin 5 → k} (p1 : v 0 + v 1 + v 2 + v 3 + v 4 = 0)

include hz p1

theorem cyc_quadric (p2 : v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2 + v 4 ^ 2 = 0) :
    2 * (cyc z v 1 * cyc z v 4 + cyc z v 2 * cyc z v 3) = 0 := by
  simp only [cyc]
  linear_combination 2 * (v 0 * v 1 + v 0 * v 2 + v 0 * v 3 + v 0 * v 4 - 2 * v 1 ^ 2 + v 1 * v 2 + v 1 * v 3 + v 1 * v 4 - 2 * v 2 ^ 2 + v 2 * v 3 + v 2 * v 4 - 2 * v 3 ^ 2 + v 3 * v
      4 - 2 * v 4 ^ 2 + z ^ 4 * (v 1 * v 4 + v 2 * v 3) + z ^ 3 * (v 1 * v 2 + v 1 * v 3 - v 1 * v 4 - v 2 * v 3 + v 2 * v 4 + v 3 * v 4) + z ^ 2 * (v 1 * v 4
      + v 2 * v 3) + z * (2 * v 1 ^ 2 - v 1 * v 2 - v 1 * v 3 - v 1 * v 4 + 2 * v 2 ^ 2 - v 2 * v 3 - v 2 * v 4 + 2 * v 3 ^ 2 - v 3 * v 4 + 2 * v 4 ^ 2)) * hz -
    (v 0 + v 1 + v 2 + v 3 + v 4) * p1 + 5 * p2

theorem cyc_cubic (p2 : v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2 + v 4 ^ 2 = 0) (p3 : v 0 ^ 3 + v 1 ^ 3 + v 2 ^ 3 + v 3 ^ 3 + v 4 ^ 3 = 0) :
    3 * (cyc z v 1 ^ 2 * cyc z v 3 + cyc z v 2 ^ 2 * cyc z v 1 + cyc z v 3 ^ 2 * cyc z v 4 + cyc z v 4 ^ 2 * cyc z v 2) = 0 := by
  simp only [cyc]
  linear_combination 3 * (3 * v 0 ^ 2 * v 1 + 3 * v 0 ^ 2 * v 2 + 3 * v 0 ^ 2 * v 3 + 3 * v 0 ^ 2 * v 4 + 3 * v 0 * v 1 ^ 2 - 4 * v 0 * v 1 * v 2 - 4 * v 0 * v 1 * v 3 - 4 * v 0 * v 1 * v 4 + 3 * v 0 * v
      2 ^ 2 - 4 * v 0 * v 2 * v 3 - 4 * v 0 * v 2 * v 4 + 3 * v 0 * v 3 ^ 2 - 4 * v 0 * v 3 * v 4 + 3 * v 0 * v 4 ^ 2 - 4 * v 1 ^ 3 + 3 * v 1 ^ 2 * v 2 + 3 * v 1 ^ 2 * v 3 +
      3 * v 1 ^ 2 * v 4 + 3 * v 1 * v 2 ^ 2 - 4 * v 1 * v 2 * v 3 - 4 * v 1 * v 2 * v 4 + 3 * v 1 * v 3 ^ 2 - 4 * v 1 * v 3 * v 4 + 3 * v 1 * v 4 ^ 2 - 4 * v 2 ^ 3 + 3 * v
      2 ^ 2 * v 3 + 3 * v 2 ^ 2 * v 4 + 3 * v 2 * v 3 ^ 2 - 4 * v 2 * v 3 * v 4 + 3 * v 2 * v 4 ^ 2 - 4 * v 3 ^ 3 + 3 * v 3 ^ 2 * v 4 + 3 * v 3 * v 4 ^ 2 - 4 * v 4 ^ 3 +
      z ^ 8 * (v 1 ^ 2 * v 2 + v 1 * v 3 ^ 2 + v 2 ^ 2 * v 4 + v 3 * v 4 ^ 2) + z ^ 7 * (-v 1 ^ 2 * v 2 + 2 * v 1 ^ 2 * v 3 + v 1 ^ 2 * v 4 + 2 * v 1 * v 2 ^ 2 - v 1 * v
      3 ^ 2 + v 1 * v 4 ^ 2 + v 2 ^ 2 * v 3 - v 2 ^ 2 * v 4 + v 2 * v 3 ^ 2 + 2 * v 2 * v 4 ^ 2 + 2 * v 3 ^ 2 * v 4 - v 3 * v 4 ^ 2) + z ^ 6 * (2 * v 1 ^ 3 - 2 * v 1 ^ 2 * v
      3 - v 1 ^ 2 * v 4 - 2 * v 1 * v 2 ^ 2 + 4 * v 1 * v 2 * v 3 + 4 * v 1 * v 2 * v 4 + 4 * v 1 * v 3 * v 4 - v 1 * v 4 ^ 2 + 2 * v 2 ^ 3 - v 2 ^ 2 * v 3 - v 2 * v
      3 ^ 2 + 4 * v 2 * v 3 * v 4 - 2 * v 2 * v 4 ^ 2 + 2 * v 3 ^ 3 - 2 * v 3 ^ 2 * v 4 + 2 * v 4 ^ 3) + z ^ 5 * (-2 * v 1 ^ 3 + 3 * v 1 ^ 2 * v 2 + v 1 ^ 2 * v 3 + 2 * v
      1 ^ 2 * v 4 + v 1 * v 2 ^ 2 + 3 * v 1 * v 3 ^ 2 + 2 * v 1 * v 4 ^ 2 - 2 * v 2 ^ 3 + 2 * v 2 ^ 2 * v 3 + 3 * v 2 ^ 2 * v 4 + 2 * v 2 * v 3 ^ 2 + v 2 * v 4 ^ 2 - 2 * v
      3 ^ 3 + v 3 ^ 2 * v 4 + 3 * v 3 * v 4 ^ 2 - 2 * v 4 ^ 3) + z ^ 4 * (v 0 * v 1 ^ 2 + 2 * v 0 * v 1 * v 2 + 2 * v 0 * v 1 * v 3 + v 0 * v 2 ^ 2 + 2 * v 0 * v 2 * v 4 +
      v 0 * v 3 ^ 2 + 2 * v 0 * v 3 * v 4 + v 0 * v 4 ^ 2 - v 1 ^ 2 * v 2 + 2 * v 1 ^ 2 * v 3 + v 1 ^ 2 * v 4 + 2 * v 1 * v 2 ^ 2 - v 1 * v 3 ^ 2 + v 1 * v 4 ^ 2 + v
      2 ^ 2 * v 3 - v 2 ^ 2 * v 4 + v 2 * v 3 ^ 2 + 2 * v 2 * v 4 ^ 2 + 2 * v 3 ^ 2 * v 4 - v 3 * v 4 ^ 2) + z ^ 3 * (v 0 * v 1 ^ 2 + 4 * v 0 * v 1 * v 4 + v 0 * v 2 ^ 2 +
      4 * v 0 * v 2 * v 3 + v 0 * v 3 ^ 2 + v 0 * v 4 ^ 2 + v 1 ^ 2 * v 2 + v 1 * v 3 ^ 2 + v 2 ^ 2 * v 4 + v 3 * v 4 ^ 2) + z ^ 2 * (v 0 * v 1 ^ 2 + 2 * v 0 * v 1 * v 2
      + 2 * v 0 * v 1 * v 3 + v 0 * v 2 ^ 2 + 2 * v 0 * v 2 * v 4 + v 0 * v 3 ^ 2 + 2 * v 0 * v 3 * v 4 + v 0 * v 4 ^ 2) + z * (-3 * v 0 * v 1 ^ 2 + 4 * v 0 * v 1 * v 2
      + 4 * v 0 * v 1 * v 3 + 4 * v 0 * v 1 * v 4 - 3 * v 0 * v 2 ^ 2 + 4 * v 0 * v 2 * v 3 + 4 * v 0 * v 2 * v 4 - 3 * v 0 * v 3 ^ 2 + 4 * v 0 * v 3 * v 4 - 3 * v 0 * v
      4 ^ 2 + 4 * v 1 ^ 3 - 3 * v 1 ^ 2 * v 2 - 3 * v 1 ^ 2 * v 3 - 3 * v 1 ^ 2 * v 4 - 3 * v 1 * v 2 ^ 2 + 4 * v 1 * v 2 * v 3 + 4 * v 1 * v 2 * v 4 - 3 * v 1 * v 3 ^ 2 +
      4 * v 1 * v 3 * v 4 - 3 * v 1 * v 4 ^ 2 + 4 * v 2 ^ 3 - 3 * v 2 ^ 2 * v 3 - 3 * v 2 ^ 2 * v 4 - 3 * v 2 * v 3 ^ 2 + 4 * v 2 * v 3 * v 4 - 3 * v 2 * v 4 ^ 2 + 4 * v 3 ^ 3
      - 3 * v 3 ^ 2 * v 4 - 3 * v 3 * v 4 ^ 2 + 4 * v 4 ^ 3)) * hz +
    2 * (v 0 + v 1 + v 2 + v 3 + v 4) ^ 2 * p1 - 15 * (v 0 + v 1 + v 2 + v 3 + v 4) * p2 + 25 * p3

/-- The coordinates `cyc z v` determine `5 v`. -/
theorem cyc_inverse : 5 * v 0 = z ^ 0 * cyc z v 1 + z ^ 0 * cyc z v 2 + z ^ 0 * cyc z v 3 + z ^ 0 * cyc z v 4 ∧
    5 * v 1 = z ^ 1 * cyc z v 1 + z ^ 2 * cyc z v 2 + z ^ 3 * cyc z v 3 + z ^ 4 * cyc z v 4 ∧
    5 * v 2 = z ^ 2 * cyc z v 1 + z ^ 4 * cyc z v 2 + z ^ 1 * cyc z v 3 + z ^ 3 * cyc z v 4 ∧
    5 * v 3 = z ^ 3 * cyc z v 1 + z ^ 1 * cyc z v 2 + z ^ 4 * cyc z v 3 + z ^ 2 * cyc z v 4 ∧
    5 * v 4 = z ^ 4 * cyc z v 1 + z ^ 3 * cyc z v 2 + z ^ 2 * cyc z v 3 + z ^ 1 * cyc z v 4 := by
  simp only [cyc]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linear_combination -(v 1 + v 2 + v 3 + v 4) * hz + p1
  · linear_combination -(v 0 - 4 * v 1 + v 2 + v 3 + v 4 * z ^ 4 + v 4 * z ^ 2 + v 4 + z ^ 3 * (v 2 + v 3 - v 4) + z * (4 * v 1 - v 2 - v 3 - v 4)) * hz + p1
  · linear_combination -(v 0 + v 1 - 4 * v 2 + v 3 * z ^ 4 + v 3 * z ^ 2 + v 3 + v 4 + z ^ 3 * (v 1 - v 3 + v 4) + z * (-v 1 + 4 * v 2 - v 3 - v 4)) * hz + p1
  · linear_combination -(v 0 + v 1 + v 2 * z ^ 4 + v 2 * z ^ 2 + v 2 - 4 * v 3 + v 4 + z ^ 3 * (v 1 - v 2 + v 4) + z * (-v 1 - v 2 + 4 * v 3 - v 4)) * hz + p1
  · linear_combination -(v 0 + v 1 * z ^ 4 + v 1 * z ^ 2 + v 1 + v 2 + v 3 - 4 * v 4 + z ^ 3 * (-v 1 + v 2 + v 3) + z * (-v 1 - v 2 - v 3 + 4 * v 4)) * hz + p1

end relations

section curve

variable {a b c d : k}

/-- The four quotients `a² / (c d)`, `b⁴ / (b⁴ - a² d b + a d³)`, `-(c⁴ + a³ d - a d² c) / c⁴` and `b² c / d³` are equal on the curve
`a d + b c = a² c + b² a + c² d + d² b = 0` in `ℙ³`. -/
theorem quotients_eq (h1 : a * d + b * c = 0) (h2 : a ^ 2 * c + b ^ 2 * a + c ^ 2 * d + d ^ 2 * b = 0) :
    a ^ 2 * (b ^ 4 - a ^ 2 * d * b + a * d ^ 3) = b ^ 4 * (c * d) ∧ a ^ 2 * c ^ 4 = -(c ^ 4 + a ^ 3 * d - a * d ^ 2 * c) * (c * d) ∧
      a ^ 2 * d ^ 3 = b ^ 2 * c * (c * d) ∧
      b ^ 4 * c ^ 4 = -(c ^ 4 + a ^ 3 * d - a * d ^ 2 * c) * (b ^ 4 - a ^ 2 * d * b + a * d ^ 3) ∧
      b ^ 4 * d ^ 3 = b ^ 2 * c * (b ^ 4 - a ^ 2 * d * b + a * d ^ 3) ∧
      -(c ^ 4 + a ^ 3 * d - a * d ^ 2 * c) * d ^ 3 = b ^ 2 * c * c ^ 4 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination (-a ^ 3 * b + a ^ 2 * d ^ 2 - a * b * c * d - b ^ 3 * d) * h1 + a * b ^ 2 * h2
  · linear_combination (a ^ 2 * c * d - a * b * c ^ 2 - c ^ 2 * d ^ 2) * h1 + c ^ 3 * h2
  · linear_combination (a * d ^ 2 - b * c * d) * h1
  · linear_combination (-a ^ 4 * b * d + a ^ 3 * b ^ 2 * c + a ^ 3 * d ^ 3 + a ^ 2 * b ^ 4 - a * c * d ^ 4 + 2 * b ^ 3 * c ^ 3 +
      b * c ^ 2 * d ^ 3 + c ^ 4 * d ^ 2) * h1 + (-a * b ^ 3 * c - b * c ^ 3 * d) * h2
  · linear_combination (-b ^ 5 - b ^ 2 * c * d ^ 2) * h1 + b ^ 3 * d * h2
  · linear_combination (-a ^ 2 * d ^ 3 + a * b * c * d ^ 2 + a * c ^ 3 * d - b * c ^ 4 + c * d ^ 4) * h1 - c ^ 2 * d ^ 2 * h2

variable [IsDomain k]

theorem den_ne_zero (h1 : a * d + b * c = 0) (h2 : a ^ 2 * c + b ^ 2 * a + c ^ 2 * d + d ^ 2 * b = 0) (hb : b ≠ 0) :
    b ^ 4 - a ^ 2 * d * b + a * d ^ 3 ≠ 0 := by
  intro h
  have hb4 := pow_ne_zero 4 hb
  have h3 : b ^ 4 * (c * d) = 0 := by rw [← (quotients_eq h1 h2).1, h, mul_zero]
  rcases mul_eq_zero.1 ((mul_eq_zero.1 h3).resolve_left hb4) with rfl | rfl
  · rcases mul_eq_zero.1 (show a * d = 0 by linear_combination h1) with rfl | rfl
    · exact hb4 (by linear_combination h)
    · exact hb4 (by linear_combination h)
  · exact hb4 (by linear_combination h)

/-- A point of the curve with `a² = t c d`, other than `[1 : 0 : 0 : 0]`, is one of three points with `a = 0`, or `a` and `c` determine it
and `(t³ + t²) c⁵ = (1 - t) a⁵`. -/
theorem fibre (h1 : a * d + b * c = 0) (h2 : a ^ 2 * c + b ^ 2 * a + c ^ 2 * d + d ^ 2 * b = 0) (h : b ≠ 0 ∨ c ≠ 0 ∨ d ≠ 0) {t : k}
    (ht : t * (c * d) = a ^ 2) : (a = 0 ∧ ((c = 0 ∧ d = 0) ∨ (b = 0 ∧ d = 0) ∨ (b = 0 ∧ c = 0))) ∨
      (a ≠ 0 ∧ t ≠ 0 ∧ c ≠ 0 ∧ (t ^ 3 + t ^ 2) * c ^ 5 = (1 - t) * a ^ 5 ∧ t * c ^ 2 * b = -a ^ 3) := by
  by_cases ha : a = 0
  · subst ha
    refine .inl ⟨rfl, ?_⟩
    rcases mul_eq_zero.1 (show b * c = 0 by linear_combination h1) with rfl | rfl
    · rcases mul_eq_zero.1 (show c ^ 2 * d = 0 by linear_combination h2) with h3 | rfl
      · exact .inr (.inr ⟨rfl, pow_eq_zero_iff two_ne_zero |>.1 h3⟩)
      · exact .inr (.inl ⟨rfl, rfl⟩)
    · rcases mul_eq_zero.1 (show d ^ 2 * b = 0 by linear_combination h2) with h3 | rfl
      · exact .inl ⟨rfl, pow_eq_zero_iff two_ne_zero |>.1 h3⟩
      · exact .inr (.inr ⟨rfl, rfl⟩)
  · have h3 : t * (c * d) ≠ 0 := ht ▸ pow_ne_zero 2 ha
    have ht0 := left_ne_zero_of_mul h3
    have hc := left_ne_zero_of_mul (right_ne_zero_of_mul h3)
    have h4 : t * c ^ 2 * b = -a ^ 3 := by linear_combination t * c * h1 - a * ht
    refine .inr ⟨ha, ht0, hc, mul_left_cancel₀ (pow_ne_zero 2 ha) ?_, h4⟩
    linear_combination t ^ 3 * c ^ 4 * h2 - a * t * (t * c ^ 2 * b - a ^ 3) * h4 - t ^ 2 * c ^ 5 * ht - (t * (c * d)) ^ 2 * h4 +
      a ^ 3 * (t * (c * d) + a ^ 2) * ht

end curve

end BringCyclicCoordinates
