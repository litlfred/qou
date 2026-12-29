/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Star.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The Wronskian of two sequences

`W(u, v) = u₁ v₀ - u₀ v₁` for two consecutive values of two sequences in a commutative ring with an involution. A
self-conjugate `u` is recovered from `W(u, v)` and `W(v̄, v)`, and changing the comparison sequence `v` changes `W(u, v)`
linearly. No statement divides.
-/

namespace MathlibExt

variable {R : Type*} [CommRing R]

/-- the Wronskian of two consecutive pairs -/
def discreteWronskian (u₀ u₁ v₀ v₁ : R) : R := u₁ * v₀ - u₀ * v₁

variable [StarRing R] {x y r : R}

theorem mul_discreteWronskian_left (hx : star x = x) (hy : star y = y) (v₀ v₁ : R) :
    x * discreteWronskian (star v₀) (star v₁) v₀ v₁ = star v₀ * discreteWronskian x y v₀ v₁ - v₀ * star (discreteWronskian x y v₀ v₁) := by
  simp only [discreteWronskian, star_sub, star_mul', hx, hy]; ring

theorem mul_discreteWronskian_right (hx : star x = x) (hy : star y = y) (v₀ v₁ : R) :
    y * discreteWronskian (star v₀) (star v₁) v₀ v₁ = star v₁ * discreteWronskian x y v₀ v₁ - v₁ * star (discreteWronskian x y v₀ v₁) := by
  simp only [discreteWronskian, star_sub, star_mul', hx, hy]; ring

/-- change of the comparison sequence -/
theorem discreteWronskian_change (hx : star x = x) (hy : star y = y) (hr : star r = r) {P Q s q v₀ v₁ s₁ : R} (h0 : r * v₀ = P)
    (h1 : r * v₁ = P + r ^ 2 * Q) (h2 : s₁ = s + r ^ 2 * q) :
    (P * star Q - star P * Q) * discreteWronskian x y s s₁ = r * (discreteWronskian x y v₀ v₁ * (star Q * s - star P * q) -
      star (discreteWronskian x y v₀ v₁) * (Q * s - P * q)) := by
  have e : r * discreteWronskian x y v₀ v₁ = (y - x) * P - x * r ^ 2 * Q := by
    unfold discreteWronskian; linear_combination y * h0 - x * h1
  have e' := congrArg star e
  simp only [star_sub, star_mul', star_pow, hx, hy, hr] at e'
  rw [h2]
  unfold discreteWronskian at e e' ⊢
  linear_combination (-(star Q * s - star P * q)) * e + (Q * s - P * q) * e'

/-- recovering the value from the Wronskian -/
theorem discreteWronskian_value (hx : star x = x) (hy : star y = y) (hr : star r = r) {s q s₁ : R} (h2 : s₁ = s + r ^ 2 * q) :
    r ^ 2 * x * (s * star q - star s * q) = discreteWronskian x y s s₁ * star s - star (discreteWronskian x y s s₁) * s := by
  rw [h2]
  simp only [discreteWronskian, star_sub, star_add, star_mul', star_pow, hx, hy, hr]; ring

end MathlibExt
