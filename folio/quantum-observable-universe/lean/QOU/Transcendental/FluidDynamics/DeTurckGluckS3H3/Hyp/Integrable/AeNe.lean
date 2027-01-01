import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.VolSingleton

/-!
# Local integrability of the kernels in hyperbolic space: `ae_ne`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `ae_ne`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma ae_ne (x : H3) : ∀ᵐ y ∂vol, y ≠ x := by simpa [ae_iff] using vol_singleton x

end QOU.FluidDynamics.H3
