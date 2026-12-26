/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies.Delambre₃

set_option autoImplicit false

/-!
# Delambre's analogies: `delambre₄`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

namespace Triangle

variable (h : Triangle p q r t₁ t₂ t₃)

include h

/-- **Fourth analogy.** -/
theorem delambre₄ : Real.sin (r / 2) * Real.sin ((t₂ - t₃) / 2) = Real.sin ((p - q) / 2) * Real.sin (t₁ / 2) := by
  obtain ⟨h1, h2, h3, h4⟩ := h.half_r
  obtain ⟨sp, sq, sr, sa⟩ := h.basics
  obtain ⟨m1, m2⟩ := h.mixed
  have d := h.delambre₂
  have y : 0 < Real.sin ((p + q) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith [h.p0, h.q0]) (by linarith [h.p1, h.q1])
  refine mul_left_cancel₀ (mul_pos y h4).ne' ?_
  have s := Real.sin_sub t₂ t₃
  have t := two_half (t₂ - t₃)
  have a := two_half t₁
  have c : Real.sin ((p + q) / 2) * Real.sin ((p - q) / 2) = (Real.cos q - Real.cos p) / 2 := by
    rw [Real.cos_sub_cos, show (q + p) / 2 = (p + q) / 2 by ring, show (q - p) / 2 = -((p - q) / 2) by ring, Real.sin_neg]
    ring
  have cr := Real.sin_sq_add_cos_sq r
  have k := sq_half_sin r
  have key : Real.sin r ^ 2 * ((1 - Real.cos r) / 2 * Real.sin (t₂ - t₃)) =
      Real.sin r ^ 2 * ((Real.cos q - Real.cos p) / 2 * Real.sin t₁) := by
    rw [s, mul_sub (((1 : ℝ) - Real.cos r) / 2)]
    linear_combination (1 - Real.cos r) / 2 * (m1 - m2) + ((Real.cos q - Real.cos p) / 2 * Real.sin t₁) * (-cr)
  have key := mul_left_cancel₀ (by positivity) key
  rw [← k, t, a] at key
  rw [← d]
  linear_combination key / 2 - (Real.sin (t₁ / 2) * Real.cos (t₁ / 2)) * c +
    (-(Real.sin ((p - q) / 2) * Real.sin (t₁ / 2))) * d

end Triangle

end MathlibExt.Spherical
