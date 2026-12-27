import QOU.Transcendental.Observations.HeliumHartree.IntegralRadial

/-!
# `HeliumHartree`, step 2 of 10: `integrable_radial`

Split from `QOU.Transcendental.Observations.HeliumHartree` so that each module carries one archimedean step.
The file's overview is in `HeliumHartree.lean`. Statement and proof unchanged.

Archimedean step: T3 integrable_radial
-/

open MeasureTheory Set Real Module
namespace QOU.Observations.HeliumHartree
open QOU.Nuclear.FccBallCoulombLimit.Newton QOU.Observations.HeliumScaleBalance
  QOU.Observations.RydbergContentLadder

/-- Convergence of radial integrals on `ℝ³`. -/
theorem integrable_radial {f : ℝ → ℝ} :
    Integrable (fun x : E3 => f ‖x‖) ↔ IntegrableOn (fun r => r ^ 2 * f r) (Ioi 0) := by
  have h := integrable_fun_norm_addHaar (volume : Measure E3) (f := f)
  simpa using h

end QOU.Observations.HeliumHartree
