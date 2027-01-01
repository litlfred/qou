import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.HasDerivAtKq

/-!
# The pointwise identities for the kernel in hyperbolic space: `hasDerivAt_kp`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities`.

Archimedean step: T2 `hasDerivAt_kp`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hasDerivAt_kp {c : ℝ} (hc : 1 < c) : HasDerivAt kp (kp' c) c := by
  refine ((hasDerivAt_id c).mul (hasDerivAt_kq hc)).congr_deriv ?_
  simp only [id, kp', one_mul]

end QOU.FluidDynamics.H3
