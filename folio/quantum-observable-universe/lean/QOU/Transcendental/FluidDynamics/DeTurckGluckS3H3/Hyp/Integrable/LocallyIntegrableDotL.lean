import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.AesmOfContinuousOn
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.ContinuousGch
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.ContinuousOnKq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.KqMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.KqPos
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.LocallyIntegrableOfBound
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.NormGch

/-!
# Local integrability of the kernels in hyperbolic space: `locallyIntegrable_dotL`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `locallyIntegrable_dotL`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

theorem locallyIntegrable_dotL : LocallyIntegrable (dotL kq) vol := by
  refine locallyIntegrable_of_bound (g := fun _ => 1) (aesm_of_continuousOn
    (continuousOn_kq.smul ((innerSL ℝ).continuous.comp continuous_gch).continuousOn)) continuous_const fun x hx => ?_
  rw [dotL, norm_smul, innerSL_apply_norm, norm_gch, Real.norm_of_nonneg (kq_pos hx).le, ← kq_mul hx]
  exact le_of_eq (by ring)

end QOU.FluidDynamics.H3
