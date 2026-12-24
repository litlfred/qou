/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies.SqCosAdd

set_option autoImplicit false

/-!
# Delambre's analogies: `sq_cos_sub`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

namespace Triangle

variable (h : Triangle p q r t₁ t₂ t₃)

include h

theorem sq_cos_sub : Real.sin (r / 2) ^ 2 * Real.cos ((t₂ - t₃) / 2) ^ 2 =
    Real.sin ((p + q) / 2) ^ 2 * Real.cos (t₁ / 2) ^ 2 := by
  obtain ⟨sp, sq, sr, sa⟩ := h.basics
  obtain ⟨k1, k2⟩ := h.products
  rw [sq_half_cos, sq_half_cos, sq_half_sin, sq_half_sin, Real.cos_add, Real.cos_sub]
  have cp := Real.sin_sq_add_cos_sq p
  have cq := Real.sin_sq_add_cos_sq q
  have cr := Real.sin_sq_add_cos_sq r
  have ca := Real.sin_sq_add_cos_sq t₁
  have e := h.ha
  have ne : Real.sin r ^ 2 * (Real.sin p * Real.sin q) ≠ 0 := by positivity
  refine mul_left_cancel₀ ne ?_
  have u : (Real.sin p * Real.sin q) ^ 2 * Real.sin t₁ ^ 2 = (1 - Real.cos p ^ 2) * (1 - Real.cos q ^ 2) -
      (Real.cos p * Real.cos q - Real.cos r) ^ 2 := by
    rw [show Real.cos p * Real.cos q - Real.cos r = Real.sin p * Real.sin q * Real.cos t₁ by linarith,
      show 1 - Real.cos p ^ 2 = Real.sin p ^ 2 by linarith, show 1 - Real.cos q ^ 2 = Real.sin q ^ 2 by linarith]
    linear_combination (Real.sin p ^ 2 * Real.sin q ^ 2) * ca
  have v : (Real.sin p * Real.sin q) ^ 2 = (1 - Real.cos p ^ 2) * (1 - Real.cos q ^ 2) := by
    rw [show 1 - Real.cos p ^ 2 = Real.sin p ^ 2 by linarith, show 1 - Real.cos q ^ 2 = Real.sin q ^ 2 by linarith]; ring
  have l : Real.sin r ^ 2 * (Real.sin p * Real.sin q) * ((1 - Real.cos r) / 2 *
      ((1 + (Real.cos t₂ * Real.cos t₃ + Real.sin t₂ * Real.sin t₃)) / 2)) =
      (1 - Real.cos r) / 4 * (Real.sin r ^ 2 * (Real.sin p * Real.sin q) +
        (Real.cos p * Real.cos r - Real.cos q) * (Real.cos q * Real.cos r - Real.cos p) +
        (Real.sin p * Real.sin q) ^ 2 * Real.sin t₁ ^ 2) := by
    linear_combination (1 - Real.cos r) / 4 * k1 + (1 - Real.cos r) / 4 * (Real.sin p * Real.sin q) * k2
  have m : Real.sin r ^ 2 * (Real.sin p * Real.sin q) * ((1 - (Real.cos p * Real.cos q - Real.sin p * Real.sin q)) / 2 *
      ((1 + Real.cos t₁) / 2)) = Real.sin r ^ 2 / 4 * ((1 - Real.cos p * Real.cos q + Real.sin p * Real.sin q) *
        (Real.sin p * Real.sin q + (Real.cos p * Real.cos q - Real.cos r))) := by
    rw [e]; ring
  rw [l, m, u, show Real.sin r ^ 2 = 1 - Real.cos r ^ 2 by linarith]
  linear_combination (-(1 - Real.cos r ^ 2) / 4) * v

end Triangle

end MathlibExt.Spherical
