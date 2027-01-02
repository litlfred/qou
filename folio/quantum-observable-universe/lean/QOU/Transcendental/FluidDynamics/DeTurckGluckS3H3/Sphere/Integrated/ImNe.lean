import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# The integrated identities on the 3-sphere: `im_ne`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated`.

Archimedean step: T3 `im_ne`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma im_ne {z : S3} (h1 : z ≠ 1) (h : z ≠ opp) : ‖im z‖ ≠ 0 := by
  rw [norm_im]; exact (sin_pos_of_pos_of_lt_pi (dist_pos.2 h1) (dist_lt_pi h)).ne'

end QOU.FluidDynamics.S3
