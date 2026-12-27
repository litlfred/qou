import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `lob_three_quarters`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 lob_three_quarters
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem lob_three_quarters : Lob (3 * π / 4) = -(Cl_2 (π / 2) / 2) := by
  unfold Lob
  rw [show 2 * (3 * π / 4) = -(π / 2) + 2 * π by ring, Cl_2_add_two_pi, Cl_2_neg, neg_div]

end QOU.Knot.WhiteheadChain
