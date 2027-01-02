/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.LintegralHeight

set_option autoImplicit false

/-!
# Integration over a cone in the light cone: `lintegral_radius`
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

theorem lintegral_radius {t : ℝ} (ht : 0 < t) :
    ∫⁻ u in Ioi (0 : ℝ), ENNReal.ofReal (2 * u ^ 3 * t * Real.exp (-(u ^ 2 * t ^ 2))) = ENNReal.ofReal ((t ^ 3)⁻¹) := by
  have e := integral_rpow_mul_exp_neg_mul_rpow (p := 2) (q := 3) (b := t ^ 2) two_pos (by norm_num) (by positivity)
  have i := integrableOn_rpow_mul_exp_neg_mul_rpow (p := 2) (s := 3) (b := t ^ 2) (by norm_num) (by norm_num) (by positivity)
  have k : ∀ u : ℝ, 2 * u ^ 3 * t * Real.exp (-(u ^ 2 * t ^ 2)) = 2 * t * (u ^ (3 : ℝ) * Real.exp (-t ^ 2 * u ^ (2 : ℝ))) := fun u => by
    rw [show (3 : ℝ) = (3 : ℕ) by norm_num, Real.rpow_natCast, show (2 : ℝ) = (2 : ℕ) by norm_num, Real.rpow_natCast,
      show -t ^ 2 * u ^ 2 = -(u ^ 2 * t ^ 2) by ring]
    push_cast; ring
  simp only [k]
  rw [← ofReal_integral_eq_lintegral_ofReal (i.const_mul _), integral_const_mul, e]
  · congr 1
    rw [show (-(3 + 1) / 2 : ℝ) = ((-2 : ℤ) : ℝ) by norm_num, Real.rpow_intCast, show ((3 + 1) / 2 : ℝ) = 2 by norm_num, show Real.Gamma 2 = 1 by simpa using Real.Gamma_nat_eq_factorial 1]
    rw [zpow_neg]
    field_simp
  · refine (ae_restrict_iff' measurableSet_Ioi).2 (Filter.Eventually.of_forall fun u hu => ?_)
    have hu : 0 < u := hu
    dsimp only [Pi.zero_apply]
    positivity

end MathlibExt.LightCone
