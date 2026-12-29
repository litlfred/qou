import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ChainJonesKpt

/-!
# Whitehead chains: `lemma_1_one_belt`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 lemma_1_one_belt
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

/-- **van der Veen, Lemma 1, one belt.** For every `a ∈ ℤ` and `c, d ≥ 0`,
`J_N(W_{a,1,c,d})(e^{2πi/N}) = φ_N Σ_{n<N} (2n+1) χ_{N,n}^{4a−c+d} (Σ_{k<N−n} S_{n,k})^{c+d}`.

Cited result: arxiv-math-0611181v2#lemma:1 -/
theorem lemma_1_one_belt {N : ℕ} (hN : 1 ≤ N) (a : ℤ) (c d : ℕ) :
    chainJones (rootPoint N) N a 1 c d
      = phi N c d * ∑ n ∈ Finset.range N, ((2 * n + 1 : ℕ) : ℂ)
          * chi N n ^ (4 * a - c + d) * (innerSum N n : ℂ) ^ (c + d) := by
  rw [chainJones_kpt hN]
  simp

end QOU.Knot.WhiteheadChain
