import QOU.Core.HyperbolicVolume.TruncatedCorners
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Lorentz

/-!
# Truncated tetrahedra with the same angles are congruent: definitions

Definitions for `Congruence.lean`.
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

/-- A half-space as a vector of the Lorentz model. -/
def toL (P : Vec) : ℝ × ℂ × ℝ := (-P.c, P.b, -P.a)

/-- A vector of the Lorentz model as a half-space. -/
def ofL (X : ℝ × ℂ × ℝ) : Vec := ⟨-X.2.2, X.2.1, -X.1⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
