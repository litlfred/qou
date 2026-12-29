import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.KptNeZero
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.KptPowSelf

/-!
# Whitehead chains: `framing_one_kpt`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 framing_one_kpt
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

theorem framing_one_kpt {N : ℕ} (hN : 1 ≤ N) :
    rootPoint N ^ ((N : ℤ) ^ 2 - 1) * (-1) ^ ((N : ℤ) - 1)
      = Complex.exp ((((N : ℝ) - 1) * π / N : ℝ) * I) := by
  have hp := kpoint_prefactor hN
  change rootPoint N ^ _ = _ at hp
  rw [← hp, zpow_add₀ (kpt_ne_zero N), zpow_mul, kpt_pow_self hN]

end QOU.Knot.WhiteheadChain
