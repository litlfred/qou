/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckHelicityBound

/-!
# `DeTurckGluckR3`, step 2: the size of the Biot–Savart integral

`|u × v| ≤ |u| |v|`, and the kernel `(y - x) / (4π|y - x|³)` has length `1 / (4π|y - x|²)`.

Archimedean step: T3 `enorm_biotSavart_le`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real

/-- `|BS(V)(y)| ≤ ∫_Ω |V(x)| / (4π|y - x|²) dx`. -/
theorem enorm_biotSavart_le (Ω : Set E3) (V : E3 → E3) (y : E3) :
    ‖biotSavart Ω V y‖ₑ
      ≤ ∫⁻ x in Ω, ‖V x‖ₑ * ENNReal.ofReal ((4 * π)⁻¹ * ‖y - x‖⁻¹ ^ 2) := by
  have hcross : ∀ u v : E3, ‖cross u v‖ ≤ ‖u‖ * ‖v‖ := by
    intro u v
    refine le_of_sq_le_sq ?_ (by positivity)
    rw [mul_pow, EuclideanSpace.norm_sq_eq, EuclideanSpace.norm_sq_eq,
      EuclideanSpace.norm_sq_eq]
    simp only [cross, Fin.sum_univ_three, cross_apply]
    simp
    nlinarith [sq_nonneg (u 0 * v 0 + u 1 * v 1 + u 2 * v 2)]
  have hker : ∀ x, ‖gradKernelR3 x y‖ = (4 * π)⁻¹ * ‖y - x‖⁻¹ ^ 2 := by
    intro x
    rw [gradKernelR3, norm_smul, Real.norm_of_nonneg (by positivity)]
    by_cases h : ‖y - x‖ = 0
    · simp [h]
    · field_simp
  refine (enorm_integral_le_lintegral_enorm _).trans (lintegral_mono fun x => ?_)
  rw [← ofReal_norm, ← ofReal_norm, ← ENNReal.ofReal_mul (norm_nonneg _), ← hker x]
  exact ENNReal.ofReal_le_ofReal (hcross _ _)

end QOU.FluidDynamics.DeTurckGluck
