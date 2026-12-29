import QOU.Transcendental.FluidDynamics.Sphere3.Transport.NormGradDist
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.HasDerivAtDist
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.TransportSelf
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.TransportParallel

/-!
# Parallel transport and the gradient of the distance in the 3-sphere

`S³` is the group of unit quaternions. A tangent vector at `y` is `y a` with `a` an imaginary
quaternion, so it is read as a vector of `ℝ³`: `frame y a = y a` is an isometry onto the vectors
orthogonal to `y`, and `comp y` is its inverse there, `0` on `y` (`frame_comp`, `comp_frame`). A curve
has frame velocity `u` when its derivative in `ℝ⁴` is `frame y u` (`FrameVel`).

* `gradDist x y`: the gradient of `d(x, ·)` at `y`. It is a unit vector (`norm_gradDist`), and the
  derivative of `d(x, γ)` along a curve is its inner product with the velocity
  (`hasDerivAt_dist`), for `y ≠ -x`, where the distance is differentiable.
* `transport y x`: the parallel transport from `x` to `y` along the minimal geodesic. In `ℝ⁴` it is
  `v ↦ v - ⟪y, v⟫/(1 + ⟪x, y⟫) (x + y)`, the rotation that takes `x` to `y` and fixes the vectors
  orthogonal to both. The covariant derivative on `S³ ⊂ ℝ⁴` is the tangential part of the derivative,
  and `transport_parallel` says that along every curve that leaves `x` in the direction of the
  gradient of the distance, thus along the geodesic, it is `0` for the transported vector.
* At `y = -x` there is no unique minimal geodesic, and both are given arbitrary values; the point
  has measure zero.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/
