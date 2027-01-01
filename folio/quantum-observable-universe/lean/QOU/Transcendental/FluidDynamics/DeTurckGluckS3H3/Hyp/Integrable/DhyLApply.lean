import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs

/-!
# Local integrability of the kernels in hyperbolic space: `dhyL_apply`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `dhyL_apply`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma dhyL_apply (x : H3) (v : T3) : dhyL x v = dhy x v := by
  refine PiLp.ext fun i => ?_
  simp only [dhyL, Fin.sum_univ_three, ContinuousLinearMap.add_apply, ContinuousLinearMap.smulRight_apply, PiLp.proj_apply,
    PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
  fin_cases i <;> simp [dhy, bas_apply] <;> ring

end QOU.FluidDynamics.H3
