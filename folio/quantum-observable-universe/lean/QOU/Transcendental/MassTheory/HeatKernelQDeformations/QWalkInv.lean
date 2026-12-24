import QOU.Transcendental.MassTheory.HeatKernelQDeformations.QWalkAtOne

/-!
# `HeatKernelQDeformations`, step 5 of 6: `qWalk_inv`

Split from `QOU.Transcendental.MassTheory.HeatKernelQDeformations` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HeatKernelQDeformations.lean`.

Archimedean step: T3 qWalk_inv
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace HeatKernelQDeformations

open Real HeatKernelLeadingCoeffGaussian

/-- **The q-walk coefficient is bar-invariant.** -/
theorem qWalk_inv {q t : ℝ} (hq : 0 < q) (ht : 0 < t) :
    qWalkLeadingCoeff q⁻¹ t = qWalkLeadingCoeff q t := by
  rw [qWalk_leadingCoeff_eq (inv_pos.mpr hq) ht, qWalk_leadingCoeff_eq hq ht, qTwo, qTwo,
    inv_inv, add_comm]

end HeatKernelQDeformations
end QOU.Archimedean
