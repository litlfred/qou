import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ContinuousPhase
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExistsRacahIntervalEq

/-!
# The phase function has a maximum

Archimedean step: T3 exists_isMaxOn_phase

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

/-- The phase function attains its maximum on the interval. -/
theorem exists_isMaxOn_phase {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) :
    ∃ x ∈ racahInterval θ, IsMaxOn (phase θ) (racahInterval θ) x := by
  obtain ⟨i, j, e, hij⟩ := exists_racahInterval_eq h
  rw [e]
  exact isCompact_Icc.exists_isMaxOn (Set.nonempty_Icc.2 hij.le) (continuous_phase θ).continuousOn

end QOU.HyperbolicVolume.TruncatedTetrahedron
