import QOU.Transcendental.MassTheory.HeatKernelQDeformations.QHeatLeadingCoeffEq

/-!
# `HeatKernelQDeformations`, step 2 of 6: `qWalk_leadingCoeff_eq`

Split from `QOU.Transcendental.MassTheory.HeatKernelQDeformations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HeatKernelQDeformations.lean`.

Archimedean step: T3 qWalk_leadingCoeff_eq
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace HeatKernelQDeformations

open Real HeatKernelLeadingCoeffGaussian

/-- **q-walk: `a₀ = 1/(2π[2]_q)`** for every `t > 0`. -/
theorem qWalk_leadingCoeff_eq {q t : ℝ} (hq : 0 < q) (ht : 0 < t) :
    qWalkLeadingCoeff q t = 1 / (2 * π * qTwo q) := by
  have h2 := qTwo_pos hq
  unfold qWalkLeadingCoeff
  rw [gaussMass_eq _ (by positivity)]
  have : π ≠ 0 := pi_ne_zero
  field_simp
  ring

end HeatKernelQDeformations
end QOU.Archimedean
