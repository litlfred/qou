import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateForm
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Envelope
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-!
# The derivative of the growth rate: definitions

Definitions for `RateDerivative.lean`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

/-- The colours on the segment that starts at the regular octahedron. -/
noncomputable def ray (v : Fin 6 → ℝ) (s : ℝ) (e : Fin 6) : ℝ := 1 / 2 + s * v e

/-- The derivatives of the right ends of the interval. -/
noncomputable def qVel (v : Fin 6 → ℝ) : Fin 4 → ℝ := ![sqSum v 0, sqSum v 1, sqSum v 2, 0]

end QOU.HyperbolicVolume.TruncatedTetrahedron
