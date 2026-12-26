import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `kpt_pow_self`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 kpt_pow_self
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

theorem kpt_pow_self {N : ℕ} (hN : 1 ≤ N) : rootPoint N ^ (N : ℤ) = -1 := by
  have hN0 : (N : ℝ) ≠ 0 := by positivity
  unfold rootPoint
  rw [kpoint_zpow, ← Complex.exp_pi_mul_I]
  congr 3
  push_cast; field_simp

end QOU.Knot.WhiteheadChain
