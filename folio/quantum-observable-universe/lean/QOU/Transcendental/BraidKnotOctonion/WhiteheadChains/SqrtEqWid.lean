import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `sqrt_eq_wid`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 sqrt_eq_wid
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem sqrt_eq_wid (N : ℕ) : Real.sqrt N = Real.sqrt 2 * wid N := by
  unfold wid
  rw [← Real.sqrt_mul (by norm_num)]
  congr 1; ring

end QOU.Knot.WhiteheadChain
