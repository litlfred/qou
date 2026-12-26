/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.FormRay

set_option autoImplicit false

/-!
# Integration over a cone in the light cone: `measurable_kernel`
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

/-- the integrand in the new coordinates -/
@[irreducible] noncomputable def kernel (A : Set (Fin 4 → ℝ)) (u : ℝ) (x : ℂ × ℝ) : ℝ≥0∞ :=
  A.indicator (fun _ => 1) (halfRay x) * ENNReal.ofReal (2 * u ^ 3 * x.2 * Real.exp (-(u ^ 2 * x.2 ^ 2)))

variable {A : Set (Fin 4 → ℝ)}

theorem measurable_kernel (hA : MeasurableSet A) : Measurable fun p : ℝ × (ℂ × ℝ) => kernel A p.1 p.2 := by
  unfold kernel
  refine Measurable.mul ?_ (by fun_prop)
  exact (measurable_const.indicator hA).comp (measurable_ray.comp measurable_snd)

end MathlibExt.LightCone
