/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import QOU.Core.QPochhammerThetaTerm

/-!
# The exponent `n(n-1)/2`

Integer identities for the exponents of the theta series `∑ p^{n(n-1)/2} x^n` and of the basic
hypergeometric series `₁φ₁`.
-/

set_option autoImplicit false

namespace QOU.Core.HahnExtonExponents

open QOU.Core.QPochhammerThetaTerm

theorem two_mul_half (n : ℤ) : 2 * (n * (n - 1) / 2) = n * (n - 1) := by
  have := two_mul_tri (n - 1)
  rw [tri, sub_add_cancel, mul_comm (n - 1)] at this
  exact this

theorem half_eq_tri_sub (n : ℤ) : n * (n - 1) / 2 = tri n - n := by
  have : 2 * (n * (n - 1) / 2) = 2 * (tri n - n) := by
    linear_combination two_mul_half n - two_mul_tri n
  omega

theorem half_succ (n : ℤ) : (n + 1) * (n + 1 - 1) / 2 = n * (n - 1) / 2 + n := by
  have : 2 * ((n + 1) * (n + 1 - 1) / 2) = 2 * (n * (n - 1) / 2 + n) := by
    linear_combination two_mul_half (n + 1) - two_mul_half n
  omega

theorem natCast_half (k : ℕ) : ((k * (k - 1) / 2 : ℕ) : ℤ) = (k : ℤ) * (k - 1) / 2 := by
  cases k with
  | zero => rfl
  | succ k => push_cast; simp

/-- The exponents of `p` when the theta series is multiplied by `₁φ₁`. -/
theorem half_add (n : ℤ) (k : ℕ) :
    (n + k) * (n + k - 1) / 2 + ((k * (k - 1) / 2 : ℕ) : ℤ) + ((2 * k : ℕ) : ℤ) =
      n * (n - 1) / 2 + ((k * (k + 1) : ℕ) : ℤ) + n * k := by
  rw [natCast_half]
  have : 2 * ((n + k) * (n + k - 1) / 2 + (k : ℤ) * (k - 1) / 2 + ((2 * k : ℕ) : ℤ)) =
      2 * (n * (n - 1) / 2 + ((k * (k + 1) : ℕ) : ℤ) + n * k) := by
    push_cast
    linear_combination two_mul_half (n + k) + two_mul_half (k : ℤ) - two_mul_half n
  omega

end QOU.Core.HahnExtonExponents
