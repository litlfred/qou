/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.LintegralRadius

set_option autoImplicit false

/-!
# Integration over a cone in the light cone: `continuous_form`
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

/-- the halfRay of the point `(z, t)` -/
noncomputable def halfRay (x : ℂ × ℝ) : Fin 4 → ℝ := ![1, ‖x.1‖ ^ 2 + x.2 ^ 2, x.1.re, x.1.im]

/-- the inverse of `coord` -/
def back (x : ℝ × ℝ × ℂ) : Fin 4 → ℝ := ![x.1, x.2.1, x.2.2.re, x.2.2.im]

theorem continuous_form : Continuous (form : (Fin 4 → ℝ) → ℝ) := by unfold form; fun_prop

end MathlibExt.LightCone
