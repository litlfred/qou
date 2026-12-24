import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm
import QOU.Transcendental.ConeJacksonLimit.ContinuousBlochD

/-!
# The volume is continuous up to dihedral angle zero: definitions

Definitions for `VolumeContinuity.lean`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology TruncatedChain QOU.Archimedean.FiveTermProof

variable {x : Fin 6 → ℝ}

/-- The three points lie on edges and are different. -/
abbrev Tame (a b c : Fin 4 × Fin 4) : Prop :=
  a.1 ≠ a.2 ∧ b.1 ≠ b.2 ∧ c.1 ≠ c.2 ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c

end QOU.HyperbolicVolume.TruncatedTetrahedron
