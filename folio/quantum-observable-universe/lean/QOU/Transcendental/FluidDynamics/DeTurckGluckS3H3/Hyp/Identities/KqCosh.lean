import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs

/-!
# The pointwise identities for the kernel in hyperbolic space: `kq_cosh`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities`.

Archimedean step: T2 `kq_cosh`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma kq_cosh {α : ℝ} (h : 0 < α) : kq (cosh α) = (sinh α ^ 3)⁻¹ := by
  rw [kq, show cosh α ^ 2 - 1 = sinh α ^ 2 by rw [cosh_sq]; ring, sqrt_sq (sinh_pos_iff.2 h).le]

end QOU.FluidDynamics.H3
