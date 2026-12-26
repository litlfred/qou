/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

set_option autoImplicit false

/-!
# Delambre's analogies

A spherical triangle with sides `p, q, r` and exterior angles `t₁` (opposite `r`), `t₂` (opposite `q`), `t₃`
(opposite `p`).
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

/-- `(p, q, r)` are the sides and `t₁, t₂, t₃` the exterior angles of a spherical triangle -/
structure Triangle (p q r t₁ t₂ t₃ : ℝ) : Prop where
  p0 : 0 < p
  p1 : p < Real.pi
  q0 : 0 < q
  q1 : q < Real.pi
  r0 : 0 < r
  r1 : r < Real.pi
  a0 : 0 < t₁
  a1 : t₁ < Real.pi
  b0 : 0 < t₂
  b1 : t₂ < Real.pi
  c0 : 0 < t₃
  c1 : t₃ < Real.pi
  ha : Real.cos r = Real.cos p * Real.cos q - Real.sin p * Real.sin q * Real.cos t₁
  hb : Real.cos q = Real.cos p * Real.cos r - Real.sin p * Real.sin r * Real.cos t₂
  hc : Real.cos p = Real.cos q * Real.cos r - Real.sin q * Real.sin r * Real.cos t₃

/-- the rule of sines -/
theorem sine_aux {p q r t₁ t₂ : ℝ} (p0 : 0 < Real.sin p) (q0 : 0 < Real.sin q) (r0 : 0 < Real.sin r)
    (a0 : 0 < Real.sin t₁) (b0 : 0 < Real.sin t₂)
    (ha : Real.cos r = Real.cos p * Real.cos q - Real.sin p * Real.sin q * Real.cos t₁)
    (hb : Real.cos q = Real.cos p * Real.cos r - Real.sin p * Real.sin r * Real.cos t₂) :
    Real.sin r * Real.sin t₂ = Real.sin q * Real.sin t₁ := by
  have sp := Real.sin_sq_add_cos_sq p
  have sq := Real.sin_sq_add_cos_sq q
  have sr := Real.sin_sq_add_cos_sq r
  have sa := Real.sin_sq_add_cos_sq t₁
  have sb := Real.sin_sq_add_cos_sq t₂
  have h : (Real.sin p * (Real.sin r * Real.sin t₂)) ^ 2 = (Real.sin p * (Real.sin q * Real.sin t₁)) ^ 2 := by
    have e1 : (Real.sin p * (Real.sin q * Real.sin t₁)) ^ 2 = Real.sin p ^ 2 * Real.sin q ^ 2 -
        (Real.cos p * Real.cos q - Real.cos r) ^ 2 := by
      rw [show Real.cos p * Real.cos q - Real.cos r = Real.sin p * Real.sin q * Real.cos t₁ by linarith]
      linear_combination (Real.sin p ^ 2 * Real.sin q ^ 2) * sa
    have e2 : (Real.sin p * (Real.sin r * Real.sin t₂)) ^ 2 = Real.sin p ^ 2 * Real.sin r ^ 2 -
        (Real.cos p * Real.cos r - Real.cos q) ^ 2 := by
      rw [show Real.cos p * Real.cos r - Real.cos q = Real.sin p * Real.sin r * Real.cos t₂ by linarith]
      linear_combination (Real.sin p ^ 2 * Real.sin r ^ 2) * sb
    rw [e1, e2, show Real.sin p ^ 2 = 1 - Real.cos p ^ 2 by linarith, show Real.sin q ^ 2 = 1 - Real.cos q ^ 2 by linarith,
      show Real.sin r ^ 2 = 1 - Real.cos r ^ 2 by linarith]
    ring
  have := (pow_left_inj₀ (by positivity) (by positivity) two_ne_zero).1 h
  exact mul_left_cancel₀ p0.ne' this

end MathlibExt.Spherical
