import QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian.GaussMassIntegrand

/-!
# `HeatKernelLeadingCoeffGaussian`, step 2 of 4: `gaussMass_eq`

Split from `QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HeatKernelLeadingCoeffGaussian.lean`.

Archimedean step: T3 gaussMass_eq
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace HeatKernelLeadingCoeffGaussian

open Real MeasureTheory
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.Archimedean.EmPerLoopMeasureConditionalReal

/-- **`M(t) = 4πt`.** -/
theorem gaussMass_eq (t : ℝ) (ht : 0 < t) : gaussMass t = 4 * π * t := by
  unfold gaussMass
  have hp := integral_prod_mul (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))
    (fun x : ℝ => Real.exp (-(1 / (4 * t)) * x ^ 2))
    (fun y : ℝ => Real.exp (-(1 / (4 * t)) * y ^ 2))
  rw [Measure.volume_eq_prod, hp, integral_gaussian]
  have hb : 0 < 1 / (4 * t) := by positivity
  rw [← sq, Real.sq_sqrt (by positivity)]
  field_simp

end HeatKernelLeadingCoeffGaussian
end QOU.Archimedean
