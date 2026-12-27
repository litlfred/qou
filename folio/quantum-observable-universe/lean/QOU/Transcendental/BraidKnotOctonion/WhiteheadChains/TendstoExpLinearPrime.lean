import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `tendsto_exp_linear'`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_exp_linear'
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem tendsto_exp_linear' {c : ℝ} (hc : 0 < c) :
    Tendsto (fun N : ℕ => Real.exp (-(c * N))) atTop (𝓝 0) :=
  Real.tendsto_exp_neg_atTop_nhds_zero.comp
    (tendsto_natCast_atTop_atTop.const_mul_atTop hc : Tendsto (fun N : ℕ => c * (N : ℝ)) atTop atTop)

end QOU.Knot.WhiteheadChain
