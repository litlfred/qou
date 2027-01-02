import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# The integrated identities on the 3-sphere: `sum_ker_conj`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated`.

Archimedean step: T3 `sum_ker_conj`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma sum_ker_conj (z : S3) (d : Fin 3 → ℝ) :
    ∑ a, ((rot z⁻¹ (bas a)) 0 • d 0 + (rot z⁻¹ (bas a)) 1 • d 1 + (rot z⁻¹ (bas a)) 2 • d 2) • ker (-1) z (bas a) =
      ker 1 z (∑ a, d a • bas a) := by
  have h3 := re_im z
  refine PiLp.ext fun i => ?_
  simp only [Fin.sum_univ_three, inner3, rot, re_inv, im_inv, ker, PiLp.add_apply, PiLp.smul_apply, PiLp.neg_apply, smul_eq_mul,
    cross_apply3, bas_apply]
  generalize kP (re z) = p at *
  generalize re z = c at *
  generalize im z = Z at *
  fin_cases i <;> simp <;> grind

end QOU.FluidDynamics.S3
