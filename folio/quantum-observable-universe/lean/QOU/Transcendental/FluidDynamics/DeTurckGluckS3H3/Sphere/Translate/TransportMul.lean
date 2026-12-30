import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.CompFrameMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.CompMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.InnerFrameMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.InnerMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate.ReNe

/-!
# The kernels of the Biot–Savart integrals as functions on the group: `transport_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate`.

Archimedean step: T2 `transport_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma transport_mul (y : S3) {z : S3} (h : z ≠ opp) (v : T3) :
    S3.transport y (y * z) v = re z • v + cross (im z) v + (inner ℝ (im z) v / (1 + re z)) • im z := by
  have h1 : y.v ≠ -(y * z).v := fun e => re_ne h (by rw [← inner_mul y z]; exact (inner_eq_neg_one_iff _ _).2 e)
  rw [transport_apply h1, ambient_apply, map_sub, map_smul, map_add, comp_mul, comp_self, add_zero, comp_frame_mul, inner_frame_mul,
    inner_mul, neg_div, neg_smul, sub_neg_eq_add]

end QOU.FluidDynamics.S3
