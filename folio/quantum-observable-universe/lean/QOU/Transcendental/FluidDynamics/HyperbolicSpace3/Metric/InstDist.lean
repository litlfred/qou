import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.Defs

/-!
# Hyperbolic 3-space, upper half-space model: definitions

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

namespace H3

noncomputable instance : Dist H3 := ⟨fun p q => dist (pt 0 p.t p.pos) (pt ‖p.z - q.z‖ q.t q.pos)⟩

end H3

end QOU.FluidDynamics
