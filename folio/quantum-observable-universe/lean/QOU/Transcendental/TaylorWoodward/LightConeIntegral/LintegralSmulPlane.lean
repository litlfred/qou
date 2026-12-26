/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.LintegralCoord

set_option autoImplicit false

/-!
# Integration over a cone in the light cone: `lintegral_smul_plane`
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

theorem lintegral_smul_plane {u : ℝ} (hu : 0 < u) {H : ℂ → ℝ≥0∞} (hH : Measurable H) :
    ∫⁻ z : ℂ, H z = ENNReal.ofReal (u ^ 2) * ∫⁻ z : ℂ, H (u • z) := by
  have m := Measure.map_addHaar_smul (volume : Measure ℂ) hu.ne'
  have e := lintegral_map (μ := (volume : Measure ℂ)) hH (measurable_const_smul u)
  rw [m, lintegral_smul_measure, Complex.finrank_real_complex, abs_of_pos (by positivity)] at e
  rw [← e, smul_eq_mul, ← mul_assoc, ← ENNReal.ofReal_mul (by positivity), mul_inv_cancel₀ (by positivity), ENNReal.ofReal_one, one_mul]

end MathlibExt.LightCone
