import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `norm_lead`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 norm_lead
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem norm_lead (N : ℕ) (a : ℤ) (c d : ℕ) :
    ‖lead N a c d‖ = Real.exp (chainVol c d * N / (2 * π)) := by
  unfold lead
  rw [Complex.norm_exp]
  congr 1
  rw [show ((chainVol c d : ℂ) + Complex.I * chainCS a c d) * N / (2 * π)
      = ((chainVol c d * N / (2 * π) : ℝ) : ℂ) + ((chainCS a c d * N / (2 * π) : ℝ) : ℂ) * Complex.I by
    push_cast; ring]
  rw [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero, add_zero]

end QOU.Knot.WhiteheadChain
