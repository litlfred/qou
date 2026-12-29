import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ChainJonesKpt
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.BeltKpt

/-!
# Whitehead chains: `lemma_1_odd`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 lemma_1_odd
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

/-- **van der Veen, Lemma 1, at least two belts, `N = 2M + 1`**:
`J_N(W_{a,b,c,d})(e^{2πi/N}) = φ_N N^b χ_{N,M}^{4a−c+d} (Σ_{k≤M} S_{M,k})^{c+d}`.

Cited result: arxiv-math-0611181v2#lemma:1 -/
theorem lemma_1_odd (M : ℕ) (a : ℤ) {b : ℕ} (hb : 2 ≤ b) (c d : ℕ) :
    chainJones (rootPoint (2 * M + 1)) (2 * M + 1) a b c d
      = phi (2 * M + 1) c d * ((2 * M + 1 : ℕ) : ℂ) ^ b
          * chi (2 * M + 1) M ^ (4 * a - c + d) * (whiteheadKashaev (2 * M + 1) M : ℂ) ^ (c + d) := by
  rw [chainJones_kpt (by omega), Finset.sum_eq_single M]
  · rw [belt_kpt (by omega) (by omega), if_pos rfl]
    have : innerSum (2 * M + 1) M = whiteheadKashaev (2 * M + 1) M := by
      unfold innerSum whiteheadKashaev
      rw [show 2 * M + 1 - M = M + 1 by omega]
    rw [this]
    obtain ⟨b, rfl⟩ : ∃ b', b = b' + 1 := ⟨b - 1, by omega⟩
    rw [Nat.add_sub_cancel, pow_succ]
    ring
  · intro n hn hne
    rw [belt_kpt (by omega) (Finset.mem_range.mp hn), if_neg (by omega), zero_pow (by omega)]
    ring
  · intro h
    exact absurd (Finset.mem_range.mpr (by omega)) h

end QOU.Knot.WhiteheadChain
