import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.Defs

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`: `hasDerivAt_inv_sin`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra`.

Archimedean step: T3 `hasDerivAt_inv_sin`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

lemma hasDerivAt_inv_sin {α : ℝ} (h : sin α ≠ 0) :
    HasDerivAt (fun α => (π - α) * (sin α)⁻¹) (-(sin α)⁻¹ - (π - α) * cos α / sin α ^ 2) α := by
  refine (((hasDerivAt_id α).const_sub π).mul ((hasDerivAt_sin α).inv h)).congr_deriv ?_
  simp only [id, Pi.inv_apply]
  ring

end QOU.FluidDynamics.S3
