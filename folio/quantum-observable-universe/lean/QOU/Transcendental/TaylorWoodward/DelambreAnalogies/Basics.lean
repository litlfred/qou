/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies.Products

set_option autoImplicit false

/-!
# Delambre's analogies: `basics`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

namespace Triangle

variable (h : Triangle p q r t₁ t₂ t₃)

include h

theorem basics : 0 < Real.sin p ∧ 0 < Real.sin q ∧ 0 < Real.sin r ∧ 0 < Real.sin t₁ :=
  ⟨Real.sin_pos_of_pos_of_lt_pi h.p0 h.p1, Real.sin_pos_of_pos_of_lt_pi h.q0 h.q1,
    Real.sin_pos_of_pos_of_lt_pi h.r0 h.r1, Real.sin_pos_of_pos_of_lt_pi h.a0 h.a1⟩

end Triangle

end MathlibExt.Spherical
