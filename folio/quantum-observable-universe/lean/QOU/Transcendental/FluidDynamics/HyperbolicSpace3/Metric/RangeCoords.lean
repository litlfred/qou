import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.Coords

/-!
# Hyperbolic 3-space, upper half-space model: `range_coords`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric`.

Archimedean step: T3 `range_coords`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

namespace H3

lemma range_coords : range coords = {x : ℂ × ℝ | 0 < x.2} := by
  ext x
  constructor
  · rintro ⟨p, rfl⟩; exact p.pos
  · intro h; exact ⟨⟨x.1, x.2, h⟩, rfl⟩

end H3

end QOU.FluidDynamics
