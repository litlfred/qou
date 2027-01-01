import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.ImNe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.NeOppNhds
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.TendstoJAdd
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.TendstoJIm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# The integrated identities on the 3-sphere: `tendsto_flux_J`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated`.

Archimedean step: T3 `tendsto_flux_J`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma tendsto_flux_J : Tendsto (fun z => (flux z)⁻¹ * kJ (re z)) (𝓝[≠] 1) (𝓝 (-(4 * π ^ 2))) := by
  have h := (tendsto_J_im.div tendsto_J_add pi_ne_zero).const_mul (-(4 * π ^ 2))
  rw [div_self pi_ne_zero, mul_one] at h
  refine h.congr' (ne_opp_nhds.mono fun z hz => ?_)
  have := im_ne hz.1 hz.2
  have hp := pi_ne_zero
  simp only [flux, Pi.div_apply]; field_simp

end QOU.FluidDynamics.S3
