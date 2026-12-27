import QOU.Transcendental.Nuclear.NewtonShell.IntegralRadialNewton

/-!
# `NewtonShell`, step 5 of 5: `integrable_radial_newton`

Split from `QOU.Transcendental.Nuclear.NewtonShell` so that each module carries one archimedean step.
The file's overview is in `NewtonShell.lean`. Statement and proof unchanged.

Archimedean step: T3 integrable_radial_newton
-/

open MeasureTheory Set Real
open scoped ENNReal
namespace QOU.Nuclear.FccBallCoulombLimit.Newton

/-- The potential integral of a radial density converges when the radial integral does. -/
theorem integrable_radial_newton (x : E3) {f : ℝ → ℝ} (hf : Measurable f) :
    Integrable (fun y : E3 => f ‖y‖ * (1 / ‖x - y‖)) ↔
      IntegrableOn (fun r => f r * shellWeight ‖x‖ r) (Ioi 0) := by
  have key := lintegral_radial_newton x (f := fun r => ENNReal.ofReal |f r|)
    (by fun_prop)
  have e1 : ∫⁻ y : E3, ‖f ‖y‖ * (1 / ‖x - y‖)‖ₑ =
      ∫⁻ y : E3, ENNReal.ofReal |f ‖y‖| * ENNReal.ofReal (1 / ‖x - y‖) :=
    lintegral_congr fun y => by
      rw [Real.enorm_eq_ofReal_abs, abs_mul, abs_of_nonneg (show 0 ≤ 1 / ‖x - y‖ by positivity),
        ENNReal.ofReal_mul (abs_nonneg _)]
  have e2 : ∫⁻ r in Ioi 0, ‖f r * shellWeight ‖x‖ r‖ₑ =
      ∫⁻ r in Ioi 0, ENNReal.ofReal |f r| * ENNReal.ofReal (shellWeight ‖x‖ r) :=
    setLIntegral_congr_fun measurableSet_Ioi fun r hr => by
      simp only [Real.enorm_eq_ofReal_abs, abs_mul, abs_of_nonneg (shellWeight_nonneg hr),
        ENNReal.ofReal_mul (abs_nonneg _)]
  have m1 : AEStronglyMeasurable (fun y : E3 => f ‖y‖ * (1 / ‖x - y‖)) :=
    ((hf.comp measurable_norm).mul (measurable_newton x)).aestronglyMeasurable
  have m2 : AEStronglyMeasurable (fun r => f r * shellWeight ‖x‖ r) (volume.restrict (Ioi 0)) :=
    (hf.mul (measurable_shellWeight _)).aestronglyMeasurable
  simp only [IntegrableOn, Integrable, m1, m2, true_and, HasFiniteIntegral, e1, e2, key]

end QOU.Nuclear.FccBallCoulombLimit.Newton
