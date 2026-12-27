import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `chi_norm`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 chi_norm
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem chi_norm (N n : ℕ) (m : ℤ) : ‖chi N n ^ m‖ = 1 := by
  rw [norm_zpow, chi, Complex.norm_exp_ofReal_mul_I, one_zpow]

end QOU.Knot.WhiteheadChain
