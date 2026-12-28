import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ChainJonesKpt
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.BeltKpt

/-!
# Whitehead chains: `lemma_1_even`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 lemma_1_even
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

/-- **van der Veen, Lemma 1, at least two belts, `N` even**: the value is zero.

Cited result: arxiv-math-0611181v2#lemma:1 -/
theorem lemma_1_even {N : ℕ} (hN : 1 ≤ N) (he : Even N) (a : ℤ) {b : ℕ} (hb : 2 ≤ b) (c d : ℕ) :
    chainJones (rootPoint N) N a b c d = 0 := by
  rw [chainJones_kpt hN, Finset.sum_eq_zero, mul_zero]
  intro n hn
  rw [belt_kpt hN (Finset.mem_range.mp hn), if_neg, zero_pow (by omega)]
  · ring
  · rintro rfl
    exact (Nat.not_even_iff_odd.mpr ⟨n, by ring⟩) he

end QOU.Knot.WhiteheadChain
