/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Consecutive-channel spectra never have seventh-root ratios

On a three-dimensional hom space `Hom(Y, X ⊗ X ⊗ X)`, `Y` simple, of a spin `a` object of `U_q(sl₂)` (generic `q`, or the
semisimple truncated category `SU(2)_k`) the first crossing
acts diagonally in the channel basis, with consecutive channels `j, j + 1, j + 2` of `X ⊗ X`. The ratio of the
crossing's eigenvalues on channels `i + 1` and `i` is `-x ^ (i + 1)` with `x = q²` (the sign alternates between
symmetric and antisymmetric channels, and the square of the ratio is the twist ratio). That reading is classical
and not formalised here.

This file proves the algebra that rules such a spectrum out of conductor `7`: if the two consecutive ratios
`-x ^ n` and `-x ^ (n + 1)` are both seventh roots of unity, then `2 = 0`. Nothing is assumed about `x`: it may
be a root of unity of any order. The forced spectrum of `conductor_seven_spectrum` has all ratios seventh roots,
so no spin of `U_q(sl₂)`, at generic `q` or in any `SU(2)_k`, carries it.
-/

set_option autoImplicit false

namespace MathlibExt.BraidThreeDimThree

variable {R : Type*} [CommRing R]

/-- If `-x ^ n` and `-x ^ (n + 1)` are seventh roots of unity, then `2 = 0`. -/
theorem two_eq_zero_of_consecutive_seventh (x : R) (n : ℕ) (h₁ : (-x ^ n) ^ 7 = 1)
    (h₂ : (-x ^ (n + 1)) ^ 7 = 1) : (2 : R) = 0 := by
  have hx : x ^ 7 = 1 := by
    have e : (-x ^ (n + 1)) ^ 7 = (-x ^ n) ^ 7 * x ^ 7 := by ring
    rw [e, h₁, one_mul] at h₂
    exact h₂
  have e : (-x ^ n) ^ 7 = -(x ^ 7) ^ n := by ring
  rw [e, hx, one_pow] at h₁
  linear_combination -h₁

/-- A three-term spectrum `λ₀, λ₁ = -x ^ n λ₀, λ₂ = -x ^ (n + 1) λ₁` with `λ₀` a unit never has
`λ₁ ^ 7 = λ₀ ^ 7` and `λ₂ ^ 7 = λ₀ ^ 7` when `2 ≠ 0`. -/
theorem not_seventh_of_consecutive (h2 : (2 : R) ≠ 0) (x : R) (n : ℕ) {l₀ l₁ l₂ : R}
    (hu : IsUnit l₀) (e₁ : l₁ = -x ^ n * l₀) (e₂ : l₂ = -x ^ (n + 1) * l₁)
    (h₁ : l₁ ^ 7 = l₀ ^ 7) (h₂ : l₂ ^ 7 = l₀ ^ 7) : False := by
  have hu7 : IsUnit (l₀ ^ 7) := hu.pow 7
  have r₁ : (-x ^ n) ^ 7 = 1 := by
    apply hu7.mul_left_cancel
    calc l₀ ^ 7 * (-x ^ n) ^ 7 = l₁ ^ 7 := by rw [e₁]; ring
      _ = l₀ ^ 7 * 1 := by rw [h₁, mul_one]
  have r₂ : (-x ^ (n + 1)) ^ 7 = 1 := by
    apply hu7.mul_left_cancel
    calc l₀ ^ 7 * (-x ^ (n + 1)) ^ 7 = (-x ^ (n + 1)) ^ 7 * ((-x ^ n) ^ 7 * l₀ ^ 7) := by
          rw [r₁]; ring
      _ = l₂ ^ 7 := by rw [e₂, e₁]; ring
      _ = l₀ ^ 7 * 1 := by rw [h₂, mul_one]
  exact h2 (two_eq_zero_of_consecutive_seventh x n r₁ r₂)

end MathlibExt.BraidThreeDimThree
