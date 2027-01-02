import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.Defs

/-!
# Fields of finite energy without divergence and curl on `H³` are zero: `hasDerivAt_cv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique`.

Archimedean step: T3 `hasDerivAt_cv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {W : H3 → T3}

lemma hasDerivAt_cv (n : ℕ) (c : ℝ) : HasDerivAt (cv n) (cv' n c) c := by
  have h1 : HasDerivAt (fun c : ℝ => 2 - c / ((n : ℝ) + 1)) (-(1 / ((n : ℝ) + 1))) c := ((hasDerivAt_id c).div_const _).const_sub 2
  refine ((S3.hasDerivAt_st _).comp c h1).congr_deriv ?_
  rw [cv']; ring

end QOU.FluidDynamics.H3
