import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.CFactRootGe
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.CFactRootLt
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RegFactNonneg

/-!
# The absolute value of a quantum factorial

Archimedean step: T3 norm_cFact_root

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset Filter Topology

theorem norm_cFact_root {n : ℕ} (hn : 0 < n) (k : ℕ) : ‖cFact n (root n) k‖ = regFact n k := by
  rcases lt_or_ge k n with h | h
  · rw [cFact_root_lt h]
    simp [abs_of_nonneg (regFact_nonneg n k)]
  · rw [cFact_root_ge hn h]
    simp [abs_of_nonneg (regFact_nonneg n k)]

end QOU.HyperbolicVolume.TruncatedTetrahedron
