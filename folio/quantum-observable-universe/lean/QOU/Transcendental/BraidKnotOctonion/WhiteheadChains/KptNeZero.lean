import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `kpt_ne_zero`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 kpt_ne_zero
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

theorem kpt_ne_zero (N : ℕ) : rootPoint N ≠ 0 := Complex.exp_ne_zero _

end QOU.Knot.WhiteheadChain
