import QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian.GaussMassEq

/-!
# `HeatKernelLeadingCoeffGaussian`, step 3 of 4: `leadingCoeff_eq`

Split from `QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HeatKernelLeadingCoeffGaussian.lean`.

Archimedean step: T3 leadingCoeff_eq
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace HeatKernelLeadingCoeffGaussian

open Real MeasureTheory
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.Archimedean.EmPerLoopMeasureConditionalReal

/-- The leading coefficient `t · K_t(x, x) = t / M(t)`. -/
noncomputable def leadingCoeff (t : ℝ) : ℝ := t / gaussMass t

/-- **Clause A.** `t / M(t) = 1/(4π)` for every `t > 0`. -/
theorem leadingCoeff_eq (t : ℝ) (ht : 0 < t) : leadingCoeff t = 1 / (4 * π) := by
  unfold leadingCoeff
  rw [gaussMass_eq t ht]
  have : π ≠ 0 := pi_ne_zero
  field_simp

end HeatKernelLeadingCoeffGaussian
end QOU.Archimedean
