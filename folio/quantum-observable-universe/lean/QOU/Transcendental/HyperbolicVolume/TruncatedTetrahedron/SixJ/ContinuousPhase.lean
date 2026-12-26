import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.ContinuousLob
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# The phase function is continuous

Archimedean step: T3 continuous_phase

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

theorem continuous_phase (θ : Fin 6 → ℝ) : Continuous (phase θ) := by
  have h := IdealTetrahedronConcavity.continuous_Lob
  unfold phase
  fun_prop

end QOU.HyperbolicVolume.TruncatedTetrahedron
