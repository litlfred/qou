import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.TendstoIm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.TendstoJIm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated.TendstoRe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# The integrated identities on the 3-sphere: `tendsto_J_add`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated`.

Archimedean step: T3 `tendsto_J_add`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma tendsto_J_add : Tendsto (fun z => (kJ (re z) + re z) * ‖im z‖) (𝓝[≠] 1) (𝓝 π) := by
  have h := tendsto_J_im.add (tendsto_re.mul tendsto_im.norm)
  rw [norm_zero, mul_zero, add_zero] at h
  exact h.congr fun z => by ring

end QOU.FluidDynamics.S3
