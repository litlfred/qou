/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The quadratic form of a triangle

Let `s_i`, `c_i` be the sines and cosines of the angles of a triangle: `s_2` and `c_2` are given by the
addition formulas for `π - θ_0 - θ_1`. The form `∑ d_i² cot θ_i` on `d_0 + d_1 + d_2 = 0`, multiplied by
`s_0 s_1 s_2`, is a sum of two squares, so it is positive definite. The statement needs only an ordered
commutative ring.
-/

set_option autoImplicit false

namespace MathlibExt.AngleStructure

theorem angleForm_eq {R : Type*} [CommRing R] {s₀ c₀ s₁ c₁ s₂ c₂ : R} (hs : s₂ = s₀ * c₁ + c₀ * s₁)
    (hc : c₂ = s₀ * s₁ - c₀ * c₁) (d e : R) :
    d ^ 2 * (c₀ * s₁ * s₂) + e ^ 2 * (c₁ * s₀ * s₂) + (d + e) ^ 2 * (c₂ * s₀ * s₁)
      = (c₀ * s₁ * d - c₁ * s₀ * e) ^ 2 + ((d + e) * (s₀ * s₁)) ^ 2 := by
  rw [hs, hc]; ring

theorem angleForm_definite {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {s₀ c₀ s₁ c₁ s₂ c₂ : R} (h0 : 0 < s₀) (h1 : 0 < s₁) (h2 : 0 < s₂) (hs : s₂ = s₀ * c₁ + c₀ * s₁)
    (hc : c₂ = s₀ * s₁ - c₀ * c₁) {d e : R}
    (h : d ^ 2 * (c₀ * s₁ * s₂) + e ^ 2 * (c₁ * s₀ * s₂) + (d + e) ^ 2 * (c₂ * s₀ * s₁) ≤ 0) :
    d = 0 ∧ e = 0 := by
  rw [angleForm_eq hs hc] at h
  have hx := sq_nonneg (c₀ * s₁ * d - c₁ * s₀ * e)
  have hy := sq_nonneg ((d + e) * (s₀ * s₁))
  have hx0 : c₀ * s₁ * d - c₁ * s₀ * e = 0 := pow_eq_zero_iff two_ne_zero |>.mp (by linarith)
  have hy0 : (d + e) * (s₀ * s₁) = 0 := pow_eq_zero_iff two_ne_zero |>.mp (by linarith)
  have hde : d + e = 0 := (mul_eq_zero.mp hy0).resolve_right (mul_pos h0 h1).ne'
  have hd : s₂ * d = 0 := by
    rw [hs]
    linear_combination hx0 + c₁ * s₀ * hde
  have hd0 := (mul_eq_zero.mp hd).resolve_left h2.ne'
  exact ⟨hd0, by rw [hd0, zero_add] at hde; exact hde⟩

end MathlibExt.AngleStructure
