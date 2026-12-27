import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.NormGradDist
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.HasDerivAtDist
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.CovDerivMetric
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.CovDerivTorsion
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.TransportSelf
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.TransportParallel

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space

Tangent vectors of the upper half-space are read in the orthonormal frame `t ∂₁, t ∂₂, t ∂₃`, so a
vector is an element of `ℝ³`. A curve has frame velocity `u` when its coordinates have the derivative
`t u` (`FrameVel`).

* `gradDist x y`: the gradient of `d(x, ·)` at `y`. It is a unit vector (`norm_gradDist`), and the
  derivative of `d(x, γ)` along a curve is its inner product with the velocity (`hasDerivAt_dist`).
* `covDeriv u w w' = w' + ⟪u, w⟫ e - ⟪e, w⟫ u`, `e` the vertical unit vector: the Levi-Civita
  derivative, in the frame, of a field `w` along a curve of velocity `u`. It is metric
  (`covDeriv_metric`), and for constant `u`, `w` its antisymmetric part `⟪e, u⟫ w - ⟪e, w⟫ u` is the
  bracket of the frame fields, `[t∂₃, t∂ᵢ] = t∂ᵢ`, so it has no torsion (`covDeriv_torsion`).
* `transport y x`: the parallel transport from `x` to `y` along the geodesic, the product of two
  half-turns, hence a rotation. `transport_parallel`: along every curve that leaves `x` in the
  direction of the gradient of the distance, thus along the geodesic, the transported vector has
  covariant derivative `0`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/
