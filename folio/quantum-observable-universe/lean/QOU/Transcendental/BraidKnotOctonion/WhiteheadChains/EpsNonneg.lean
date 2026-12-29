import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `eps_nonneg`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 eps_nonneg
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem eps_nonneg (N : ℕ) : 0 ≤ eps N := by
  have : 0 ≤ winF N (rad N) := winF_nonneg N (by unfold rad; positivity)
  unfold eps; positivity

end QOU.Knot.WhiteheadChain
