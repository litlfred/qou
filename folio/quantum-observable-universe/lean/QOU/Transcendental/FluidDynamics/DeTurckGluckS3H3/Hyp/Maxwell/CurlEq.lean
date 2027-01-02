import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `curl_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `curl_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma curl_eq (V : H3 → T3) (y : H3) : curl V y = ∑ a, cross (bas a) (D V y (bas a)) + cross (V y) e := by
  refine PiLp.ext fun i => ?_
  simp only [curl, cov, covDeriv, Fin.sum_univ_three, inner3, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3,
    bas_apply, e]
  fin_cases i <;> simp <;> ring

end QOU.FluidDynamics.H3
