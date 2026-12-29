import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.AmpBPos
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.WidPos

/-!
# Whitehead chains: `innerSum_eq_nrm`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 innerSum_eq_nrm
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem innerSum_eq_nrm {N : ℕ} (hN : 1 ≤ N) (n : ℕ) :
    innerSum N n = ampB N * wid N * nrm N n := by
  have h1 := ampB_pos N
  have h2 := wid_pos hN
  unfold nrm; field_simp

end QOU.Knot.WhiteheadChain
