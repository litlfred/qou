import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# Quantum factorials above `n`

Archimedean step: T3 regFact_add

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Lemma 3.7 (after Garoufalidis and Le).
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem regFact_add {n k : ℕ} (hn : 0 < n) (hk : k < n) :
    regFact n (n + k) = regFact n (n - 1) * regFact n k := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [regFact, Finset.prod_range_add, show n = n - 1 + 1 by omega, Finset.prod_range_succ]
  simp only [show n - 1 + 1 = n by omega, if_true, mul_one]
  congr 1
  refine Finset.prod_congr rfl fun j hj => ?_
  have := Finset.mem_range.1 hj
  rw [if_neg (by omega), if_neg (by omega)]
  push_cast
  rw [show π * ((n : ℝ) + j + 1) / n = π * (j + 1) / n + π by field_simp; ring, sin_add_pi, abs_neg]

end QOU.HyperbolicVolume.TruncatedTetrahedron
