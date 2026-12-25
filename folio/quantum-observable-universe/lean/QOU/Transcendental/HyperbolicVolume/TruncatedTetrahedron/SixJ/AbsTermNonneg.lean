import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RegFactNonneg

/-!
# The terms are nonnegative

Archimedean step: T3 absTerm_nonneg

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset Filter Topology

theorem absTerm_nonneg (n : ℕ) (c : Fin 6 → ℕ) (z : ℕ) : 0 ≤ absTerm n c z :=
  div_nonneg (regFact_nonneg _ _) (mul_nonneg (prod_nonneg fun _ _ => regFact_nonneg _ _)
    (prod_nonneg fun _ _ => regFact_nonneg _ _))

end QOU.HyperbolicVolume.TruncatedTetrahedron
