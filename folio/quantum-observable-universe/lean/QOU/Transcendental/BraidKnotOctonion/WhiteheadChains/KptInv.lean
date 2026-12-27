import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `kpt_inv`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 kpt_inv
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

theorem kpt_inv (N : ℕ) : (rootPoint N)⁻¹ = starRingEnd ℂ (rootPoint N) := by
  unfold rootPoint
  rw [← Complex.exp_conj, ← Complex.exp_neg]
  simp

end QOU.Knot.WhiteheadChain
