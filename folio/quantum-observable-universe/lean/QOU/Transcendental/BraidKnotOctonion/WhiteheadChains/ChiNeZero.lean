import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `chi_ne_zero`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 chi_ne_zero
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

theorem chi_ne_zero (N n : ℕ) : chi N n ≠ 0 := Complex.exp_ne_zero _

end QOU.Knot.WhiteheadChain
