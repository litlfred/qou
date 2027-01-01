import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ChPos
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ContinuousHyPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.HasDerivAtCh
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.HasDerivAtHy
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ImEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.NormHy
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.OneLeCh
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.OneLtCh
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ReEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.TinvEq

/-!
# The coordinates of the hyperboloid along the flows

`ch x = cosh d(x, 1)`, and `hy x` are the space coordinates of `x` on the hyperboloid, with `ch² = 1 + |hy|²`. The flows act linearly on
them.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/
