import QOU.Transcendental.Observations.CoulombRadialIntegralReal.Integrable

/-!
# Coulomb radial integral: the functional and its moments

The archimedean half of `QOU.Observations.CoulombRadialIntegral`, kept behind `QOU/Transcendental/`
(transcendental boundary, owner 2026-11-27): one archimedean step per module.

Archimedean step: T2 radialReal_X_pow
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombRadialIntegralReal

open Polynomial MeasureTheory Set Real QOU.Observations.CoulombRadialLadder

/-- `Q ↦ ∫₀^∞ r^a e^{−cr} Q(r) dr`. -/
noncomputable def radialReal {a c : ℝ} (ha : -1 < a) (hc : 0 < c) : ℝ[X] →+ ℝ where
  toFun Q := ∫ r in Ioi (0 : ℝ), r ^ a * rexp (-(c * r)) * Q.eval r
  map_add' P Q := by
    simp only [eval_add, mul_add]
    exact integral_add (integrableOn_eval ha hc P) (integrableOn_eval ha hc Q)
  map_zero' := by simp

/-- The moments are Gamma values. -/
theorem radialReal_X_pow {a c : ℝ} (ha : -1 < a) (hc : 0 < c) (k : ℕ) :
    radialReal ha hc (X ^ k) = (1 / c) ^ (a + k + 1) * Gamma (a + k + 1) := by
  simp only [radialReal, AddMonoidHom.coe_mk, ZeroHom.coe_mk, eval_pow, eval_X]
  have h := integral_rpow_mul_exp_neg_mul_Ioi (a := a + k + 1) (r := c)
    (by have : (0 : ℝ) ≤ k := k.cast_nonneg
        linarith) hc
  rw [← h]
  refine setIntegral_congr_fun measurableSet_Ioi fun r hr => ?_
  have hr' : (0 : ℝ) < r := hr
  rw [add_sub_cancel_right, rpow_add hr', rpow_natCast]; ring

end QOU.Transcendental.Observations.CoulombRadialIntegralReal
