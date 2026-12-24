/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies.SqHalfCos

set_option autoImplicit false

/-!
# Delambre's analogies: `sq_half_sin`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

theorem sq_half_sin (x : ℝ) : Real.sin (x / 2) ^ 2 = (1 - Real.cos x) / 2 := by
  rw [Real.sin_sq, sq_half_cos]; ring

end MathlibExt.Spherical
