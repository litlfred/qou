import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.Defs

/-!
# The kernel of the Biot–Savart integral on the 3-sphere: the pointwise identities: `inner_rot`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities`.

Archimedean step: T2 `inner_rot`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6 (Key Lemma).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3} (hz : z ≠ 1)

include hz

omit hz

lemma inner_rot (v : T3) : ∑ a, im z a * rot z v a = inner ℝ (im z) v := by
  have h3 := re_im z
  simp only [Fin.sum_univ_three, inner3, rot, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  generalize re z = c at *
  generalize im z = Z at *
  simp
  grind

end QOU.FluidDynamics.S3
