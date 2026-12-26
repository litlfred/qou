/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies.SqCosSub

set_option autoImplicit false

/-!
# Delambre's analogies: `half_r`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

namespace Triangle

variable (h : Triangle p q r t₁ t₂ t₃)

include h

theorem half_r : 0 < Real.cos (r / 2) ∧ 0 < Real.sin (r / 2) ∧ 0 < Real.sin (t₁ / 2) ∧ 0 < Real.cos (t₁ / 2) :=
  ⟨Real.cos_pos_of_mem_Ioo ⟨by linarith [h.r0, Real.pi_pos], by linarith [h.r1]⟩,
    Real.sin_pos_of_pos_of_lt_pi (by linarith [h.r0]) (by linarith [h.r1, Real.pi_pos]),
    Real.sin_pos_of_pos_of_lt_pi (by linarith [h.a0]) (by linarith [h.a1, Real.pi_pos]),
    Real.cos_pos_of_mem_Ioo ⟨by linarith [h.a0, Real.pi_pos], by linarith [h.a1]⟩⟩

end Triangle

end MathlibExt.Spherical
