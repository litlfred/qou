import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RegFactFactorPos

/-!
# Quantum factorials below `2n` are positive

Archimedean step: T3 regFact_pos

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Lemma 3.7 (after Garoufalidis and Le).
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem regFact_pos {n k : ℕ} (hk : k < 2 * n) : 0 < regFact n k :=
  Finset.prod_pos fun j hj => regFact_factor_pos (by have := Finset.mem_range.1 hj; omega)

end QOU.HyperbolicVolume.TruncatedTetrahedron
