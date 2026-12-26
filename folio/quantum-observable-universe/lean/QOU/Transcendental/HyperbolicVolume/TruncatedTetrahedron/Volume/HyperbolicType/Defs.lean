import QOU.Core.HyperbolicVolume.TruncatedCorners
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity

/-!
# Colours of hyperbolic type: definitions

Definitions for `HyperbolicType.lean`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real

/-- The dihedral angles of the colours `θ`. -/
noncomputable def angle (θ : Fin 6 → ℝ) (e : Fin 6) : ℝ := |2 * π * (θ e - 1 / 2)|

end QOU.HyperbolicVolume.TruncatedTetrahedron
