import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# Quantum factorials are nonnegative

Archimedean step: T3 regFact_nonneg

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Lemma 3.7 (after Garoufalidis and Le).
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem regFact_nonneg (n k : ℕ) : 0 ≤ regFact n k :=
  Finset.prod_nonneg fun j _ => by split_ifs <;> positivity

end QOU.HyperbolicVolume.TruncatedTetrahedron
