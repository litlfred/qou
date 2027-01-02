import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv

/-!
# The kernels of the Biot–Savart integrals as functions on the group: `deriv_phi1`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate`.

Archimedean step: T2 `deriv_phi1`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3}

lemma deriv_phi1 {α : ℝ} (h0 : 0 < α) (h1 : α < π) :
    deriv (fun α => -(1 / (16 * π ^ 2)) * α * (2 * π - α)) α = -(1 / (8 * π ^ 2) * kJ (cos α) * sin α) := by
  have hs := (sin_pos_of_pos_of_lt_pi h0 h1).ne'
  have h : HasDerivAt (fun α => -(1 / (16 * π ^ 2)) * α * (2 * π - α)) _ α :=
    (((hasDerivAt_id α).const_mul (-(1 / (16 * π ^ 2)))).mul ((hasDerivAt_id α).const_sub (2 * π)))
  rw [h.deriv, kJ_cos h0 h1]
  field_simp
  simp; ring

end QOU.FluidDynamics.S3
