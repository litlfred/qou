import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.Lemma1OneBelt

/-!
# Whitehead chains: `no_clasp`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 no_clasp
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- The expansion needs a clasp: `J_N(W_{0,1,0,0}) = N²`, which has no factor `N^{3/2}`. -/
theorem no_clasp {N : ℕ} (hN : 1 ≤ N) : chainJones (rootPoint N) N 0 1 0 0 = (N : ℂ) ^ 2 := by
  rw [lemma_1_one_belt hN]
  have : ∀ M : ℕ, ∑ n ∈ Finset.range M, ((2 * n + 1 : ℕ) : ℂ) = (M : ℂ) ^ 2 := by
    intro M
    induction M with
    | zero => simp
    | succ M ih => rw [Finset.sum_range_succ, ih]; push_cast; ring
  simp [phi, ← this N]

end QOU.Knot.WhiteheadChain
