import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.Defs

/-!
# Hyperbolic 3-space, upper half-space model: `cosh_dist_pt`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric`.

Archimedean step: T3 `cosh_dist_pt`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

namespace H3

lemma cosh_dist_pt (a b s t : ℝ) (hs : 0 < s) (ht : 0 < t) :
    Real.cosh (dist (pt a s hs) (pt b t ht)) = 1 + ((a - b) ^ 2 + (s - t) ^ 2) / (2 * s * t) := by
  rw [UpperHalfPlane.cosh_dist, Complex.dist_eq, Complex.sq_norm, Complex.normSq_apply]
  change 1 + ((a - b) * (a - b) + (s - t) * (s - t)) / (2 * s * t) = _
  ring

end H3

end QOU.FluidDynamics
