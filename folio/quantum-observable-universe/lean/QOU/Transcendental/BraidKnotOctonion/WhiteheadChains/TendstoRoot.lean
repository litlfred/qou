import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `tendsto_root`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_root
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem tendsto_root : Tendsto (fun N : ℕ => (N : ℝ) ^ ((1 : ℝ) / 5)) atTop atTop :=
  (tendsto_rpow_atTop (by norm_num)).comp tendsto_natCast_atTop_atTop

end QOU.Knot.WhiteheadChain
