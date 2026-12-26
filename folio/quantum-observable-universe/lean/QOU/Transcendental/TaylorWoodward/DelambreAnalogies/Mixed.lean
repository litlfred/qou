/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies.Sines

set_option autoImplicit false

/-!
# Delambre's analogies: `mixed`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

namespace Triangle

variable (h : Triangle p q r t₁ t₂ t₃)

include h

theorem mixed : Real.sin r ^ 2 * (Real.sin t₂ * Real.cos t₃) = Real.sin t₁ * (Real.cos q * Real.cos r - Real.cos p) ∧
    Real.sin r ^ 2 * (Real.cos t₂ * Real.sin t₃) = Real.sin t₁ * (Real.cos p * Real.cos r - Real.cos q) := by
  obtain ⟨e1, e2⟩ := h.sines
  constructor
  · linear_combination (Real.sin r * Real.cos t₃) * e1 + Real.sin t₁ * h.hc
  · linear_combination (Real.sin r * Real.cos t₂) * e2 + Real.sin t₁ * h.hb

end Triangle

end MathlibExt.Spherical
