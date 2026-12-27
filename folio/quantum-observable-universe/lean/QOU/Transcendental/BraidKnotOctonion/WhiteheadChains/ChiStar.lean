import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `chi_star`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 chi_star
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

theorem chi_star (N n : ℕ) : starRingEnd ℂ (chi N n) = (chi N n)⁻¹ := by
  unfold chi
  rw [← Complex.exp_conj, ← Complex.exp_neg]
  simp only [map_mul, Complex.conj_ofReal, Complex.conj_I, mul_neg]

end QOU.Knot.WhiteheadChain
