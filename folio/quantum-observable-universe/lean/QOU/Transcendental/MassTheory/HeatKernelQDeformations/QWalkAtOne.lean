import QOU.Transcendental.MassTheory.HeatKernelQDeformations.QHeatAtOne

/-!
# `HeatKernelQDeformations`, step 4 of 6: `qWalk_at_one`

Split from `QOU.Transcendental.MassTheory.HeatKernelQDeformations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HeatKernelQDeformations.lean`.

Archimedean step: T3 qWalk_at_one
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace HeatKernelQDeformations

open Real HeatKernelLeadingCoeffGaussian

theorem qWalk_at_one {t : ℝ} (ht : 0 < t) : qWalkLeadingCoeff 1 t = 1 / (4 * π) := by
  rw [qWalk_leadingCoeff_eq one_pos ht, qTwo]; norm_num; ring

end HeatKernelQDeformations
end QOU.Archimedean
