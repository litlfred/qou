import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn

/-!
# The dihedral angle seen from an ideal point: definitions

Definitions for `FrameOrient.lean`.
-/

set_option autoImplicit false

open QOU.FluidDynamics ComplexConjugate

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

/-- The ideal point of the edge from `i` to `j`, nearer to `i`. -/
noncomputable def idealPt (x : Fin 6 → ℝ) (a : Fin 4 × Fin 4) : ℂ :=
  (edgePt (vert x) (expNeg x) a).2.1 / ((edgePt (vert x) (expNeg x) a).2.2 : ℂ)

/-- The sign of the orientation of the vertices. -/
noncomputable def orient (x : Fin 6 → ℝ) : ℝ := ((SignType.sign (det4 (vert x)) : SignType) : ℝ)

end QOU.HyperbolicVolume.TruncatedTetrahedron
