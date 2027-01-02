import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv

/-!
# The kernels of the Biot–Savart integrals as functions on the group: `deriv_kernel`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate`.

Archimedean step: T2 `deriv_kernel`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3}

lemma deriv_kernel {α : ℝ} (h0 : 0 < α) (h1 : α < π) :
    deriv (DeTurckGluck.kernel .sphere) α = 1 / (4 * π ^ 2) * kP (cos α) * sin α := by
  have hs := (sin_pos_of_pos_of_lt_pi h0 h1).ne'
  have h : HasDerivAt (fun α => -(1 / (4 * π ^ 2)) * (π - α) / sin α) _ α :=
    ((((hasDerivAt_id α).const_sub π).const_mul (-(1 / (4 * π ^ 2)))).div (hasDerivAt_sin α) hs)
  change deriv (fun α => -(1 / (4 * π ^ 2)) * (π - α) / sin α) α = _
  rw [h.deriv, kP_cos h0 h1]
  field_simp
  simp; ring

end QOU.FluidDynamics.S3
