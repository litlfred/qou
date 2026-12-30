import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.Defs

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`: `hasDerivAt_cot_inv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra`.

Archimedean step: T3 `hasDerivAt_cot_inv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

lemma hasDerivAt_cot_inv {α : ℝ} (h : sin α ≠ 0) :
    HasDerivAt (fun α => (π - α) * cot α) (-(cos α / sin α) - (π - α) / sin α ^ 2) α := by
  have e : (fun α => (π - α) * cot α) = fun α => (π - α) * (cos α / sin α) := funext fun α => by rw [cot_eq_cos_div_sin]
  rw [e]
  refine (((hasDerivAt_id α).const_sub π).mul ((hasDerivAt_cos α).div (hasDerivAt_sin α) h)).congr_deriv ?_
  have := cos_sq_add_sin_sq α
  simp only [id, Pi.div_apply]
  field_simp
  linear_combination (α - π) * this

end QOU.FluidDynamics.S3
