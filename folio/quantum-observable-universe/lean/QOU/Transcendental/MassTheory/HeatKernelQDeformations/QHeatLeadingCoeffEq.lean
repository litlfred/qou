import QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian
import QOU.Core.QTwoPositive

/-!
# `HeatKernelQDeformations`, step 1 of 6: `qHeat_leadingCoeff_eq`

Split from `QOU.Transcendental.MassTheory.HeatKernelQDeformations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HeatKernelQDeformations.lean`.

Archimedean step: T3 qHeat_leadingCoeff_eq
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace HeatKernelQDeformations

open Real HeatKernelLeadingCoeffGaussian

/-- Leading coefficient of the corpus q-heat kernel: `t / M(t/q²)`. -/
noncomputable def qHeatLeadingCoeff (q t : ℝ) : ℝ := t / gaussMass (t / q ^ 2)

/-- Leading coefficient of the q-walk kernel: `t / M([2]_q t / 2)`. -/
noncomputable def qWalkLeadingCoeff (q t : ℝ) : ℝ := t / gaussMass (qTwo q * t / 2)

/-- **Corpus q-heat: `a₀ = q²/(4π)`** for every `t > 0`. -/
theorem qHeat_leadingCoeff_eq {q t : ℝ} (hq : q ≠ 0) (ht : 0 < t) :
    qHeatLeadingCoeff q t = q ^ 2 / (4 * π) := by
  unfold qHeatLeadingCoeff
  rw [gaussMass_eq _ (by positivity)]
  have : π ≠ 0 := pi_ne_zero
  field_simp

end HeatKernelQDeformations
end QOU.Archimedean
