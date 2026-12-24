/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies.Delambre₁

set_option autoImplicit false

/-!
# Delambre's analogies: `delambre₂`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

namespace Triangle

variable (h : Triangle p q r t₁ t₂ t₃)

include h

/-- **Second analogy.** -/
theorem delambre₂ : Real.sin (r / 2) * Real.cos ((t₂ - t₃) / 2) = Real.sin ((p + q) / 2) * Real.cos (t₁ / 2) := by
  obtain ⟨h1, h2, h3, h4⟩ := h.half_r
  have x : 0 < Real.cos ((t₂ - t₃) / 2) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith [h.b0, h.c1], by linarith [h.b1, h.c0]⟩
  have y : 0 < Real.sin ((p + q) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith [h.p0, h.q0]) (by linarith [h.p1, h.q1])
  refine (pow_left_inj₀ (by positivity) (by positivity) two_ne_zero).1 ?_
  rw [mul_pow, mul_pow]; exact h.sq_cos_sub

end Triangle

end MathlibExt.Spherical
