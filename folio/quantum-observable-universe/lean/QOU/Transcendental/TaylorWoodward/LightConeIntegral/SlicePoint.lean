/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.MeasurableKernel

set_option autoImplicit false

/-!
# Integration over a cone in the light cone: `slice_point`
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

variable {A : Set (Fin 4 → ℝ)}

theorem slice_point (hc : ∀ v, ∀ u : ℝ, 0 < u → (u • v ∈ A ↔ v ∈ A)) {u t : ℝ} (hu : 0 < u) (ht : 0 < t) (z : ℂ) :
    ENNReal.ofReal (2 * u ^ 3 * t) * A.indicator (fun v => ENNReal.ofReal (Real.exp (-form v))) (u • halfRay (z, t)) = kernel A u (z, t) := by
  unfold kernel
  by_cases h : halfRay (z, t) ∈ A
  · rw [indicator_of_mem ((hc _ _ hu).2 h), indicator_of_mem h, one_mul, form_ray, ← ENNReal.ofReal_mul (by positivity)]
  · rw [indicator_of_notMem (fun k => h ((hc _ _ hu).1 k)), indicator_of_notMem h, mul_zero, zero_mul]

end MathlibExt.LightCone
