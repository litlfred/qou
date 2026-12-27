import QOU.Transcendental.FluidDynamics.Sphere3.Volume
import QOU.Transcendental.FluidDynamics.Sphere3.Transport
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.NormBound

/-!
# DeTurck–Gluck, Theorem 7, on the 3-sphere

The unit 3-sphere has the properties that `ConstCurvature3Space` lists: its geodesic distance, its
volume and the volume of its balls (`S3.vol_ball`), the parallel transport along minimal geodesics
(`S3.transport_parallel`) and the gradient of the distance (`S3.hasDerivAt_dist`). So the bound for the
Biot–Savart operator holds on it: on a compact set of the volume of a ball of radius `R ≤ π`, the norm
is at most `(2 (1 - cos R) + (π - R) sin R)/π`.

The bound itself holds for every `ConstCurvature3Space`: it uses only that the transport is by
isometries, that the distance has unit gradient, and the volumes of balls. What makes it a statement
about the Biot–Savart operator of this space is that `biotSavartM` is built from this transport and
this gradient, which `S3.transport_parallel` and `S3.hasDerivAt_dist` identify.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §13, Thm 7.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.DeTurckGluck

/-- **The unit 3-sphere**, with the left-invariant frame of the unit quaternions. -/
noncomputable def sphereSpace : ConstCurvature3Space .sphere where
  M := S3
  vol := S3.vol
  transport := S3.transport
  transport_self := S3.transport_self
  gradDist := S3.gradDist
  gradDist_norm _ _ h := S3.norm_gradDist h
  ball_volume x _ hR hRπ := S3.vol_ball x hR (hRπ rfl)
  dist_le_pi _ := S3.dist_le_pi

/-- **DeTurck–Gluck, Theorem 7, for `S³`**: `|BS(V)| ≤ N(R) |V|` in `L²(Ω)`, with
`N(R) = (2 (1 - cos R) + (π - R) sin R)/π`.

Cited result: 0406276v1#theorem:7 -/
theorem deTurckGluckS3 : DeTurckGluckS3H3 sphereSpace := deTurckGluckS3H3 _

end QOU.FluidDynamics.DeTurckGluck
