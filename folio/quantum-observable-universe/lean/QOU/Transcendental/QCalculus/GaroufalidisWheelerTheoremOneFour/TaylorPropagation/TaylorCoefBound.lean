/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.TaylorPropagation.TaylorCoefEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `taylorCoef_bound`

Taylor coefficients along a line of parameters, and propagation of the extension from a small to a larger disc.

Archimedean step: T3 `taylorCoef_bound`
-/

open Complex Metric Set MeasureTheory Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

theorem taylorCoef_bound {f : ℂ → ℂ} {r M : ℝ} (hr : 0 < r) (h : ∀ z ∈ sphere (0:ℂ) r, ‖f z‖ ≤ M) (n : ℕ) :
    ‖taylorCoef f r n‖ ≤ M * r⁻¹ ^ n := by
  have hp := Real.pi_pos
  have h1 : ‖∫ θ in (0:ℝ)..2 * Real.pi, deriv (circleMap 0 r) θ * ((circleMap 0 r θ)⁻¹ ^ n * ((circleMap 0 r θ)⁻¹ * f (circleMap 0 r θ)))‖
      ≤ (M * r⁻¹ ^ n) * |2 * Real.pi - 0| := by
    refine intervalIntegral.norm_integral_le_of_norm_le_const fun θ _ => ?_
    have h2 := h _ (circleMap_mem_sphere (0:ℂ) hr.le θ)
    have h3 : ‖circleMap 0 r θ‖ = r := by simp [abs_of_pos hr]
    simp only [deriv_circleMap, norm_mul, norm_pow, norm_inv, h3, norm_I, mul_one]
    calc r * (r⁻¹ ^ n * (r⁻¹ * ‖f (circleMap 0 r θ)‖)) = ‖f (circleMap 0 r θ)‖ * r⁻¹ ^ n := by field_simp
      _ ≤ _ := by gcongr
  unfold taylorCoef
  rw [norm_mul]
  have h4 : ‖(2 * (Real.pi:ℂ) * I)⁻¹‖ = (2 * Real.pi)⁻¹ := by simp [abs_of_pos hp]
  rw [h4]
  rw [sub_zero, abs_of_pos (by positivity)] at h1
  calc _ ≤ (2 * Real.pi)⁻¹ * (M * r⁻¹ ^ n * (2 * Real.pi)) := by gcongr
    _ = _ := by field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
