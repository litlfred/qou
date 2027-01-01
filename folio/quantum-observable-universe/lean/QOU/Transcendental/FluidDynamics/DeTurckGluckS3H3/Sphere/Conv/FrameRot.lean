import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.ImInv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.ReInv

/-!
# Convolutions on the 3-sphere: `frame_rot`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `frame_rot`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : S3 → E}

/-- `y z (z⁻¹ a z) = y a z`. -/
lemma frame_rot (a : Fin 3) (y z : S3) :
    frame (y * z).v (rot z⁻¹ (bas a)) = qm y.v (qm !₂[0, bas a 0, bas a 1, bas a 2] z.v) := by
  have hs : z.v 0 ^ 2 = 1 - z.v 1 ^ 2 - z.v 2 ^ 2 - z.v 3 ^ 2 := by linear_combination sum_sq z.norm_v
  refine PiLp.ext fun i => ?_
  rw [rot, re_inv, im_inv, inner3, mul_v]
  simp only [re, im, cross_eq]
  fin_cases a <;> fin_cases i <;> simp [qm, frame, bas] <;> generalize z.v 0 = z0 at * <;> generalize z.v 1 = z1 at * <;>
    generalize z.v 2 = z2 at * <;> generalize z.v 3 = z3 at * <;> grind

end QOU.FluidDynamics.S3
