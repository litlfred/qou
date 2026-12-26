/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies.SqHalfSin

set_option autoImplicit false

/-!
# Delambre's analogies: `two_half`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

theorem two_half (x : ℝ) : Real.sin x = 2 * Real.sin (x / 2) * Real.cos (x / 2) := by
  rw [← Real.sin_two_mul]; ring_nf

end MathlibExt.Spherical
