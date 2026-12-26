import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# Quantum factorials from `2n` on vanish

Archimedean step: T3 regFact_eq_zero

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Lemma 3.7 (after Garoufalidis and Le).
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem regFact_eq_zero {n k : ℕ} (hn : 0 < n) (hk : 2 * n ≤ k) : regFact n k = 0 := by
  refine Finset.prod_eq_zero (Finset.mem_range.2 (by omega : 2 * n - 1 < k)) ?_
  have h : (0 : ℝ) < n := by exact_mod_cast hn
  rw [if_neg (by omega)]
  have h1 : ((2 * n - 1 : ℕ) : ℝ) + 1 = 2 * n := by
    have : 2 * n - 1 + 1 = 2 * n := by omega
    exact_mod_cast this
  rw [h1, show π * (2 * (n : ℝ)) / n = 2 * π by field_simp, sin_two_pi]
  simp

end QOU.HyperbolicVolume.TruncatedTetrahedron
