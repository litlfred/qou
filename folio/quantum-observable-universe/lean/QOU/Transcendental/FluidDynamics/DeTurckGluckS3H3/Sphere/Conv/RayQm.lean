import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.EqSmulRay
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.QmSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.RaySmul

/-!
# Convolutions on the 3-sphere: `ray_qm`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `ray_qm`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

lemma ray_qm {p : E4} (hp : p ≠ 0) (z : S3) : ray (qm p z.v) = ray p * z := by
  conv_lhs => rw [eq_smul_ray hp, qm_smul, ← mul_v]
  exact ray_smul (norm_pos_iff.2 hp) _

end QOU.FluidDynamics.S3
