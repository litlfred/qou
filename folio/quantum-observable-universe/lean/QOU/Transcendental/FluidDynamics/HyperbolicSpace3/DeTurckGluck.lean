import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.NormBound

/-!
# DeTurck–Gluck, Theorem 7, on hyperbolic 3-space

Hyperbolic 3-space, the upper half-space with `(|dz|² + dt²)/t²`, has the properties that
`ConstCurvature3Space` lists: its distance, its volume and the volume of its balls (`H3.vol_ball`), the
parallel transport along geodesics (`H3.transport_parallel`) and the gradient of the distance
(`H3.hasDerivAt_dist`). So the bound for the Biot–Savart operator holds on it: on a compact set of the
volume of a ball of radius `R`, the norm is at most `sinh R`.

The bound itself holds for every `ConstCurvature3Space`: it uses only that the transport is by
isometries, that the distance has unit gradient, and the volumes of balls. What makes it a statement
about the Biot–Savart operator of this space is that `biotSavartM` is built from this transport and
this gradient, which `H3.transport_parallel` and `H3.hasDerivAt_dist` identify.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §13, Thm 7.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.DeTurckGluck

/-- **Hyperbolic 3-space**, in the upper half-space model with the frame `t∂₁, t∂₂, t∂₃`. -/
noncomputable def hyperbolicSpace : ConstCurvature3Space .hyperbolic where
  M := H3
  vol := H3.vol
  transport := H3.transport
  transport_self := H3.transport_self
  gradDist := H3.gradDist
  gradDist_norm _ _ h := H3.norm_gradDist h
  ball_volume x _ hR _ := H3.vol_ball x hR
  dist_le_pi h := by cases h

/-- **DeTurck–Gluck, Theorem 7, for `H³`**: `|BS(V)| ≤ sinh R · |V|` in `L²(Ω)`.

Cited result: 0406276v1#theorem:7 -/
theorem deTurckGluckH3 : DeTurckGluckS3H3 hyperbolicSpace := deTurckGluckS3H3 _

end QOU.FluidDynamics.DeTurckGluck
