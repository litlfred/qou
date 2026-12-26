/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies.HalfR

set_option autoImplicit false

/-!
# Delambre's analogies: `delambre₁`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

namespace Triangle

variable (h : Triangle p q r t₁ t₂ t₃)

include h

/-- **First analogy.** -/
theorem delambre₁ : Real.cos (r / 2) * Real.sin ((t₂ + t₃) / 2) = Real.cos ((p - q) / 2) * Real.sin (t₁ / 2) := by
  obtain ⟨h1, h2, h3, h4⟩ := h.half_r
  have a := h.sq_cos_add
  have x : 0 < Real.sin ((t₂ + t₃) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith [h.b0, h.c0]) (by linarith [h.b1, h.c1])
  have y : 0 < Real.cos ((p - q) / 2) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith [h.p0, h.q1], by linarith [h.p1, h.q0]⟩
  refine (pow_left_inj₀ (by positivity) (by positivity) two_ne_zero).1 ?_
  rw [mul_pow, mul_pow]
  have b : Real.cos (r / 2) ^ 2 = Real.cos ((p - q) / 2) ^ 2 * Real.sin (t₁ / 2) ^ 2 +
      Real.cos ((p + q) / 2) ^ 2 * Real.cos (t₁ / 2) ^ 2 := by
    rw [sq_half_cos, sq_half_cos, sq_half_cos, sq_half_cos, sq_half_sin, Real.cos_add, Real.cos_sub, h.ha]; ring
  have c := Real.sin_sq_add_cos_sq ((t₂ + t₃) / 2)
  linear_combination Real.cos (r / 2) ^ 2 * c - a + b

end Triangle

end MathlibExt.Spherical
