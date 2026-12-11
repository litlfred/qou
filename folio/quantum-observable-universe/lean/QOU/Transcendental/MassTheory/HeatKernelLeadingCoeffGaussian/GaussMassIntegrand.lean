import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.Prod
import QOU.Transcendental.MassTheory.EmPerLoopMeasureConditionalReal

/-!
# `HeatKernelLeadingCoeffGaussian`, step 1 of 4: `gaussMass_integrand`

Split from `QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HeatKernelLeadingCoeffGaussian.lean`.

Archimedean step: T1 gaussMass_integrand
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace HeatKernelLeadingCoeffGaussian

open Real MeasureTheory
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.Archimedean.EmPerLoopMeasureConditionalReal

/-- The Gaussian mass on `ℝ²` at time `t`: `M(t) = ∫ exp(−(x² + y²)/(4t))`. -/
noncomputable def gaussMass (t : ℝ) : ℝ :=
  ∫ p : ℝ × ℝ, Real.exp (-(1 / (4 * t)) * p.1 ^ 2) * Real.exp (-(1 / (4 * t)) * p.2 ^ 2)

/-- The integrand is the radial Gaussian `exp(−|z|²/(4t))`. -/
theorem gaussMass_integrand (t : ℝ) (p : ℝ × ℝ) :
    Real.exp (-(1 / (4 * t)) * p.1 ^ 2) * Real.exp (-(1 / (4 * t)) * p.2 ^ 2) =
      Real.exp (-(p.1 ^ 2 + p.2 ^ 2) / (4 * t)) := by
  rw [← Real.exp_add]; congr 1; ring

end HeatKernelLeadingCoeffGaussian
end QOU.Archimedean
