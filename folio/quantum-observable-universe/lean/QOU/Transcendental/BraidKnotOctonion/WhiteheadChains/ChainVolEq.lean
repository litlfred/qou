import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `chainVol_eq`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 chainVol_eq
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem chainVol_eq (c d : ℕ) : chainVol c d = (c + d : ℕ) * (4 * Cl_2 (π / 2)) := by
  unfold chainVol Vol_Borromean; push_cast; ring

end QOU.Knot.WhiteheadChain
