import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `constMany_ne_zero`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 constMany_ne_zero
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem constMany_ne_zero (a : ℤ) (c d : ℕ) : constMany a c d ≠ 0 :=
  mul_ne_zero (mul_ne_zero (by simp) (by simp)) (Complex.exp_ne_zero _)

end QOU.Knot.WhiteheadChain
