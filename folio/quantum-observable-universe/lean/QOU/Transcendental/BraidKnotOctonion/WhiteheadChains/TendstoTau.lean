import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TauNonneg
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoSqrtMulTau

/-!
# Whitehead chains: `tendsto_tau`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_tau
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem tendsto_tau : Tendsto tau atTop (𝓝 0) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds tendsto_sqrt_mul_tau
    (Eventually.of_forall tau_nonneg) ?_
  filter_upwards [eventually_ge_atTop 1] with N hN
  have h1 : (1 : ℝ) ≤ Real.sqrt N := by
    rw [Real.one_le_sqrt]; exact_mod_cast hN
  have := tau_nonneg N
  nlinarith

end QOU.Knot.WhiteheadChain
