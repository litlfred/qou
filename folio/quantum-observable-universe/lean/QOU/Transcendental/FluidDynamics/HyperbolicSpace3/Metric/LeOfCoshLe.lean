import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.InstDist

/-!
# Hyperbolic 3-space, upper half-space model: `le_of_cosh_le`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric`.

Archimedean step: T3 `le_of_cosh_le`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

namespace H3

lemma le_of_cosh_le {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : Real.cosh a ≤ Real.cosh b) : a ≤ b := by
  rwa [Real.cosh_le_cosh, abs_of_nonneg ha, abs_of_nonneg hb] at h

end H3

end QOU.FluidDynamics
