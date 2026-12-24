/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies.TwoHalf

set_option autoImplicit false

/-!
# Delambre's analogies: `products`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

namespace Triangle

variable (h : Triangle p q r t₁ t₂ t₃)

include h

theorem products : Real.sin r ^ 2 * (Real.cos t₂ * Real.cos t₃) * (Real.sin p * Real.sin q) =
      (Real.cos p * Real.cos r - Real.cos q) * (Real.cos q * Real.cos r - Real.cos p) ∧
    Real.sin r ^ 2 * (Real.sin t₂ * Real.sin t₃) = Real.sin p * Real.sin q * Real.sin t₁ ^ 2 := by
  have sp := Real.sin_pos_of_pos_of_lt_pi h.p0 h.p1
  have sq := Real.sin_pos_of_pos_of_lt_pi h.q0 h.q1
  have sr := Real.sin_pos_of_pos_of_lt_pi h.r0 h.r1
  have sa := Real.sin_pos_of_pos_of_lt_pi h.a0 h.a1
  have sb := Real.sin_pos_of_pos_of_lt_pi h.b0 h.b1
  have sc := Real.sin_pos_of_pos_of_lt_pi h.c0 h.c1
  have e1 := sine_aux sp sq sr sa sb h.ha h.hb
  have e2 := sine_aux sq sp sr sa sc (by linarith [h.ha]) h.hc
  constructor
  · rw [show Real.cos p * Real.cos r - Real.cos q = Real.sin p * Real.sin r * Real.cos t₂ by linarith [h.hb],
      show Real.cos q * Real.cos r - Real.cos p = Real.sin q * Real.sin r * Real.cos t₃ by linarith [h.hc]]
    ring
  · calc _ = (Real.sin r * Real.sin t₂) * (Real.sin r * Real.sin t₃) := by ring
      _ = _ := by rw [e1, e2]; ring

end Triangle

end MathlibExt.Spherical
