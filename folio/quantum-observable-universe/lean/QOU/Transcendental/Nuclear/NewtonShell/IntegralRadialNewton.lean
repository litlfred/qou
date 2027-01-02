import QOU.Transcendental.Nuclear.NewtonShell.LintegralRadialNewton

/-!
# `NewtonShell`, step 4 of 5: `integral_radial_newton`

Split from `QOU.Transcendental.Nuclear.NewtonShell` so that each module carries one archimedean step.
The file's overview is in `NewtonShell.lean`. Statement and proof unchanged.

Archimedean step: T3 integral_radial_newton
-/

open MeasureTheory Set Real
open scoped ENNReal
namespace QOU.Nuclear.FccBallCoulombLimit.Newton

/-- The potential of a radial density `f` is the integral of `f(r) · 4π r² / max(r, ‖x‖)`. -/
theorem integral_radial_newton (x : E3) {f : ℝ → ℝ} (hf : Measurable f) :
    ∫ y : E3, f ‖y‖ * (1 / ‖x - y‖) = ∫ r in Ioi 0, f r * shellWeight ‖x‖ r := by
  have h := congrArg (fun μ => ∫ r, f r ∂μ) (map_norm_newton x)
  try simp only at h
  rw [integral_map measurable_norm.aemeasurable hf.aestronglyMeasurable,
    integral_withDensity_eq_integral_toReal_smul (measurable_newton x).ennreal_ofReal
      (.of_forall fun _ => ENNReal.ofReal_lt_top),
    integral_withDensity_eq_integral_toReal_smul (measurable_shellWeight _).ennreal_ofReal
      (.of_forall fun _ => ENNReal.ofReal_lt_top)] at h
  rw [show (fun y : E3 => f ‖y‖ * (1 / ‖x - y‖)) =
    fun y => (ENNReal.ofReal (1 / ‖x - y‖)).toReal • f ‖y‖ from funext fun y => by
      rw [ENNReal.toReal_ofReal (by positivity), smul_eq_mul, mul_comm], h]
  refine setIntegral_congr_fun measurableSet_Ioi fun r hr => ?_
  simp only [ENNReal.toReal_ofReal (shellWeight_nonneg hr), smul_eq_mul, mul_comm]

end QOU.Nuclear.FccBallCoulombLimit.Newton
