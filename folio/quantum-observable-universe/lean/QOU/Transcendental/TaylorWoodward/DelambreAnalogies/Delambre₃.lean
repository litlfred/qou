/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies.Mixed

set_option autoImplicit false

/-!
# Delambre's analogies: `delambre₃`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

namespace Triangle

variable (h : Triangle p q r t₁ t₂ t₃)

include h

/-- **Third analogy.** -/
theorem delambre₃ : Real.cos (r / 2) * Real.cos ((t₂ + t₃) / 2) = -(Real.cos ((p + q) / 2) * Real.cos (t₁ / 2)) := by
  obtain ⟨h1, h2, h3, h4⟩ := h.half_r
  obtain ⟨sp, sq, sr, sa⟩ := h.basics
  obtain ⟨m1, m2⟩ := h.mixed
  have d := h.delambre₁
  have y : 0 < Real.cos ((p - q) / 2) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith [h.p0, h.q1], by linarith [h.p1, h.q0]⟩
  refine mul_left_cancel₀ (mul_pos y h3).ne' ?_
  have s := Real.sin_add t₂ t₃
  have t := two_half (t₂ + t₃)
  have a := two_half t₁
  have c : Real.cos ((p - q) / 2) * Real.cos ((p + q) / 2) = (Real.cos p + Real.cos q) / 2 := by
    rw [Real.cos_add_cos]; ring
  have cr := Real.sin_sq_add_cos_sq r
  have k := sq_half_cos r
  have key : Real.sin r ^ 2 * ((1 + Real.cos r) / 2 * Real.sin (t₂ + t₃)) =
      Real.sin r ^ 2 * (-(Real.cos p + Real.cos q) / 2 * Real.sin t₁) := by
    rw [s, mul_add (((1 : ℝ) + Real.cos r) / 2)]
    linear_combination (1 + Real.cos r) / 2 * (m1 + m2) + (-(Real.cos p + Real.cos q) / 2 * Real.sin t₁) * (-cr)
  have key := mul_left_cancel₀ (by positivity) key
  rw [← k, t, a] at key
  rw [← d]
  linear_combination key / 2 + (-(Real.sin (t₁ / 2) * Real.cos (t₁ / 2))) * (-1) * c +
    (Real.cos ((p + q) / 2) * Real.cos (t₁ / 2)) * d

end Triangle

end MathlibExt.Spherical
