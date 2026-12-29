import QOU.Transcendental.Nuclear.NewtonShell.MeasurableNewton

/-!
# `NewtonShell`, step 3 of 5: `lintegral_radial_newton`

Split from `QOU.Transcendental.Nuclear.NewtonShell` so that each module carries one archimedean step.
The file's overview is in `NewtonShell.lean`. Statement and proof unchanged.

Archimedean step: T3 lintegral_radial_newton
-/

open MeasureTheory Set Real
open scoped ENNReal
namespace QOU.Nuclear.FccBallCoulombLimit.Newton

/-- The potential of a radial density `f`, with values in `[0, ∞]`. -/
theorem lintegral_radial_newton (x : E3) {f : ℝ → ℝ≥0∞} (hf : Measurable f) :
    ∫⁻ y : E3, f ‖y‖ * ENNReal.ofReal (1 / ‖x - y‖) =
      ∫⁻ r in Ioi 0, f r * ENNReal.ofReal (shellWeight ‖x‖ r) := by
  have h := congrArg (fun μ => ∫⁻ r, f r ∂μ) (map_norm_newton x)
  try simp only at h
  rw [lintegral_map hf measurable_norm, lintegral_withDensity_eq_lintegral_mul _
    (measurable_newton x).ennreal_ofReal (g := fun y => f ‖y‖) (hf.comp measurable_norm),
    lintegral_withDensity_eq_lintegral_mul _ (measurable_shellWeight _).ennreal_ofReal hf] at h
  simpa only [Pi.mul_apply, mul_comm] using h

end QOU.Nuclear.FccBallCoulombLimit.Newton
