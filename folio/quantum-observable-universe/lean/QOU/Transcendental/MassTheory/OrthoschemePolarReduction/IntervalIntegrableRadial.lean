import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral
import QOU.Transcendental.MassTheory.HyperbolicVolumeFubini
import Mathlib.Analysis.SpecialFunctions.PolarCoord

/-!
# `OrthoschemePolarReduction`, step 1 of 9: `intervalIntegrable_radial`

Split from `QOU.Transcendental.MassTheory.OrthoschemePolarReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemePolarReduction.lean`.

Archimedean step: T3 intervalIntegrable_radial
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-! ### 1. The radial integral

Elementary, and the step that turns a two-dimensional integral into Milnor's
angular one.  The `r` in the numerator is the polar Jacobian, and it is exactly
what makes the radial primitive a logarithm. -/

/-- The radial integrand is continuous on `[0, r₀]` when `r₀ < R`, hence
interval-integrable there.  Unlike the angular integrand, there is no singularity
inside the interval: the chord stays strictly inside the circle. -/
theorem intervalIntegrable_radial {R r₀ : ℝ} (hR : 0 < R) (h0 : 0 ≤ r₀) (hlt : r₀ < R) :
    IntervalIntegrable (fun r : ℝ => r / (2 * (R ^ 2 - r ^ 2))) volume 0 r₀ := by
  refine ContinuousOn.intervalIntegrable ?_
  refine ContinuousOn.div continuousOn_id (by fun_prop) ?_
  intro r hr
  rw [Set.uIcc_of_le h0] at hr
  obtain ⟨hr0, hrr⟩ := hr
  have : 0 < R ^ 2 - r ^ 2 := by nlinarith
  positivity

end QOU.Archimedean.HyperbolicVolume
