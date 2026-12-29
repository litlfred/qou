import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `lob_quarter`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 lob_quarter
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem lob_quarter : Lob (π / 4) = Cl_2 (π / 2) / 2 := by
  unfold Lob
  rw [show 2 * (π / 4) = π / 2 by ring]

end QOU.Knot.WhiteheadChain
