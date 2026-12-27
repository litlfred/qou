import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `beltFused_kpt`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 beltFused_kpt
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

theorem beltFused_kpt {N : ℕ} (hN : 1 ≤ N) (n : ℕ) :
    vdvBeltFused (rootPoint N) N n = ((2 * n + 1 : ℕ) : ℂ) := kpoint_beltFused hN n

end QOU.Knot.WhiteheadChain
