import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ContinuousImPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ContinuousRePrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ContinuousTinv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs

/-!
# The coordinates of the hyperboloid along the flows: `continuous_hy`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord`.

Archimedean step: T2 `continuous_hy`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics

namespace H3

lemma continuous_hy : Continuous hy := by
  have h1 := continuous_re'; have h2 := continuous_im'; have h3 := continuous_t; have h4 := continuous_tinv
  exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop)

end H3

end QOU.FluidDynamics
