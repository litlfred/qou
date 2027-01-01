import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.KQCos

/-!
# The kernels of the Biot–Savart integrals as functions on the group: `deriv_phi0`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate`.

Archimedean step: T2 `deriv_phi0`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3}

lemma deriv_phi0 {α : ℝ} (h0 : 0 < α) (h1 : α < π) :
    deriv (fun α => -(1 / (4 * π ^ 2)) * (π - α) * cot α) α = 1 / (4 * π ^ 2) * kQ (cos α) * sin α := by
  have hs := (sin_pos_of_pos_of_lt_pi h0 h1).ne'
  have e := sin_sq_add_cos_sq α
  have h : HasDerivAt (fun α => -(1 / (4 * π ^ 2)) * (π - α) * (cos α / sin α)) _ α :=
    ((((hasDerivAt_id α).const_sub π).const_mul (-(1 / (4 * π ^ 2)))).mul ((hasDerivAt_cos α).div (hasDerivAt_sin α) hs))
  simp only [cot_eq_cos_div_sin]
  rw [h.deriv, kQ_cos h0 h1]
  field_simp
  simp
  linear_combination (π - α) * e

end QOU.FluidDynamics.S3
