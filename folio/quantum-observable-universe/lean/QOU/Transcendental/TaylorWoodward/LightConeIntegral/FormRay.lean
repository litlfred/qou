/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.Slice

set_option autoImplicit false

/-!
# Integration over a cone in the light cone: `form_ray`
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

theorem form_ray (u t : ℝ) (z : ℂ) : form (u • halfRay (z, t)) = u ^ 2 * t ^ 2 := by
  simp only [form, halfRay, Pi.smul_apply, smul_eq_mul]
  rw [Complex.sq_norm, Complex.normSq_apply]; simp; ring

end MathlibExt.LightCone
