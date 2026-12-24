/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies.Delambre₂

set_option autoImplicit false

/-!
# Delambre's analogies: `sines`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

namespace Triangle

variable (h : Triangle p q r t₁ t₂ t₃)

include h

theorem sines : Real.sin r * Real.sin t₂ = Real.sin q * Real.sin t₁ ∧ Real.sin r * Real.sin t₃ = Real.sin p * Real.sin t₁ := by
  obtain ⟨sp, sq, sr, sa⟩ := h.basics
  exact ⟨sine_aux sp sq sr sa (Real.sin_pos_of_pos_of_lt_pi h.b0 h.b1) h.ha h.hb,
    sine_aux sq sp sr sa (Real.sin_pos_of_pos_of_lt_pi h.c0 h.c1) (by linarith [h.ha]) h.hc⟩

end Triangle

end MathlibExt.Spherical
