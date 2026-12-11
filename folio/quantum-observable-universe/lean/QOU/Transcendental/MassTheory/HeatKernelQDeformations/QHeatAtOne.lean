import QOU.Transcendental.MassTheory.HeatKernelQDeformations.QWalkLeadingCoeffEq

/-!
# `HeatKernelQDeformations`, step 3 of 6: `qHeat_at_one`

Split from `QOU.Transcendental.MassTheory.HeatKernelQDeformations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HeatKernelQDeformations.lean`.

Archimedean step: T3 qHeat_at_one
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace HeatKernelQDeformations

open Real HeatKernelLeadingCoeffGaussian

theorem qHeat_at_one {t : ℝ} (ht : 0 < t) : qHeatLeadingCoeff 1 t = 1 / (4 * π) := by
  rw [qHeat_leadingCoeff_eq one_ne_zero ht]; norm_num

end HeatKernelQDeformations
end QOU.Archimedean
