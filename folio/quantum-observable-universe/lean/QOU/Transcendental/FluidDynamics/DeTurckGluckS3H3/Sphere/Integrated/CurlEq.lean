import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# The integrated identities on the 3-sphere: `curl_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated`.

Archimedean step: T3 `curl_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma curl_eq (V : S3 → T3) (y : S3) : curl V y = ∑ a, cross (bas a) (D V y (bas a)) - (2 : ℝ) • V y := by
  refine PiLp.ext fun i => ?_
  simp only [curl, cov, Fin.sum_univ_three, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply]
  fin_cases i <;> simp <;> ring

end QOU.FluidDynamics.S3
