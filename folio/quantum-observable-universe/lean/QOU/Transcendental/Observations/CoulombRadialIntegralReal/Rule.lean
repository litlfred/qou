import QOU.Transcendental.Observations.CoulombRadialIntegralReal.Moments

/-!
# Coulomb radial integral: it integrates by parts

The archimedean half of `QOU.Observations.CoulombRadialIntegral`, kept behind `QOU/Transcendental/`
(transcendental boundary, owner 2026-11-27): one archimedean step per module.

Archimedean step: T3 isRadialIntegral_real
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombRadialIntegralReal

open Polynomial MeasureTheory Set Real QOU.Observations.CoulombRadialLadder

/-- **The integral satisfies the rule** of `CoulombRadialIntegral`, by the Gamma recurrence. -/
theorem isRadialIntegral_real {a c : ℝ} (ha : -1 < a) (hc : 0 < c) :
    IsRadialIntegral a c (radialReal ha hc) := by
  refine isRadialIntegral_of_moment (fun q P => ?_) fun k => ?_
  · simp only [radialReal, AddMonoidHom.coe_mk, ZeroHom.coe_mk, eval_mul, eval_C]
    rw [← integral_const_mul]
    exact integral_congr_ae (Filter.Eventually.of_forall fun r => by simp only; ring)
  · have hk : (0 : ℝ) < a + k + 1 := by have : (0 : ℝ) ≤ k := k.cast_nonneg
                                        linarith
    have hc' : (0 : ℝ) < 1 / c := one_div_pos.2 hc
    rw [radialReal_X_pow, radialReal_X_pow]
    have e : a + ((k + 1 : ℕ) : ℝ) + 1 = (a + k + 1) + 1 := by push_cast; ring
    rw [e, Gamma_add_one hk.ne', rpow_add_one hc'.ne']
    field_simp
    ring

end QOU.Transcendental.Observations.CoulombRadialIntegralReal
