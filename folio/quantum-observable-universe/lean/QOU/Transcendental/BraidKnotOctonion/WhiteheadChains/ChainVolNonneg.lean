import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ChainVolEq

/-!
# Whitehead chains: `chainVol_nonneg`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 chainVol_nonneg
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem chainVol_nonneg (c d : ℕ) : 0 ≤ chainVol c d := by
  rw [chainVol_eq]
  have := Cl_2_pi_div_two_pos
  positivity

end QOU.Knot.WhiteheadChain
