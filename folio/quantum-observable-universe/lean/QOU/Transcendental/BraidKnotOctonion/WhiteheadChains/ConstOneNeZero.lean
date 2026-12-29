import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `constOne_ne_zero`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 constOne_ne_zero
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem constOne_ne_zero (a : ℤ) {c d : ℕ} (h : 1 ≤ c + d) : constOne a c d ≠ 0 := by
  have hk : kap (c + d) (4 * a - c + d) ^ (1 / 2 : ℂ) ≠ 0 := by
    rw [Ne, Complex.cpow_eq_zero_iff]
    exact fun h' => kap_ne_zero h _ h'.1
  exact mul_ne_zero (mul_ne_zero (by simp) (by simp)) (div_ne_zero (Complex.exp_ne_zero _) hk)

end QOU.Knot.WhiteheadChain
