import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FaceDerivative
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Lorentz

/-!
# Turning in a moving plane: definitions

Definitions for `PlaneTurn.lean`.
-/

set_option autoImplicit false

open QOU.FluidDynamics Filter Topology ComplexConjugate

namespace QOU.HyperbolicVolume.IdealSchlafli

/-- The normal at `z` of the circle of `P`. -/
noncomputable def nu (P : ℝ × ℂ × ℝ) (z : ℂ) : ℂ := P.2.2 * z - P.2.1

end QOU.HyperbolicVolume.IdealSchlafli
