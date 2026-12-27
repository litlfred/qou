import Mathlib.Analysis.Complex.UpperHalfPlane.Metric

/-!
# Hyperbolic 3-space, upper half-space model: definitions

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

/-- Hyperbolic 3-space, upper half-space model. -/
@[ext]
structure H3 where
  z : ℂ
  t : ℝ
  pos : 0 < t

namespace H3

/-- The point `a + i t` of the upper half-plane. -/
def pt (a t : ℝ) (ht : 0 < t) : ℍ := ⟨⟨a, t⟩, ht⟩

end H3

end QOU.FluidDynamics
