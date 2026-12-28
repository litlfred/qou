import QOU.Transcendental.Observations.HeliumHartree

/-!
# `HeliumHartree`, step 1 of 10: `integral_radial`

Split from `QOU.Transcendental.Observations.HeliumHartree` so that each module carries one archimedean step.
The file's overview is in `HeliumHartree.lean`. Statement and proof unchanged.

Archimedean step: T3 integral_radial
-/

open MeasureTheory Set Real Module
namespace QOU.Observations.HeliumHartree
open QOU.Nuclear.FccBallCoulombLimit.Newton QOU.Observations.HeliumScaleBalance
  QOU.Observations.RydbergContentLadder

/-- Radial integrals on `ℝ³`. -/
theorem integral_radial (f : ℝ → ℝ) :
    ∫ x : E3, f ‖x‖ = 4 * π * ∫ r in Ioi (0 : ℝ), r ^ 2 * f r := by
  have h := integral_fun_norm_addHaar (volume : Measure E3) f
  have hv : (volume : Measure E3).real (Metric.ball 0 1) = π * 4 / 3 := by
    rw [Measure.real, EuclideanSpace.volume_ball_fin_three]
    simp; positivity
  rw [h, hv]
  simp only [finrank_euclideanSpace, Fintype.card_fin, nsmul_eq_mul, smul_eq_mul]
  norm_num
  ring

end QOU.Observations.HeliumHartree
