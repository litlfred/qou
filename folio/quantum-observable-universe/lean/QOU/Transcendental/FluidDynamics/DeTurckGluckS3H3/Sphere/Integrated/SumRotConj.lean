import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# The integrated identities on the 3-sphere: `sum_rot_conj`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated`.

Archimedean step: T3 `sum_rot_conj`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma sum_rot_conj (z : S3) (d : Fin 3 → T3) :
    ∑ a, rot z ((rot z⁻¹ (bas a)) 0 • d 0 + (rot z⁻¹ (bas a)) 1 • d 1 + (rot z⁻¹ (bas a)) 2 • d 2) a = ∑ a, d a a := by
  have h3 := re_im z
  simp only [Fin.sum_univ_three, inner3, rot, re_inv, im_inv, PiLp.add_apply, PiLp.smul_apply, PiLp.neg_apply, smul_eq_mul, cross_apply3,
    bas_apply]
  generalize re z = c at *
  generalize im z = Z at *
  generalize d 0 = d0 at *
  generalize d 1 = d1 at *
  generalize d 2 = d2 at *
  simp
  grind

end QOU.FluidDynamics.S3
