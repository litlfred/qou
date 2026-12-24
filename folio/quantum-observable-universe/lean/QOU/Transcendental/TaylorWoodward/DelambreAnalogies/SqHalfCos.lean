/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies.SineAux

set_option autoImplicit false

/-!
# Delambre's analogies: `sq_half_cos`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

theorem sq_half_cos (x : ℝ) : Real.cos (x / 2) ^ 2 = (1 + Real.cos x) / 2 := by
  rw [Real.cos_sq]; ring_nf

end MathlibExt.Spherical
