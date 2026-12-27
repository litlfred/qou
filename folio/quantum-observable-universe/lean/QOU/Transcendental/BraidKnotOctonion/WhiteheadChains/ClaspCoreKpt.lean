import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.KptNeZero
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.KptPowSelf
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.WhiteheadLinkPhaseEq

/-!
# Whitehead chains: `claspCore_kpt`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 claspCore_kpt
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

theorem claspCore_kpt {N n : ℕ} (hN : 1 ≤ N) (hn : n < N) :
    claspCore (rootPoint N) N n = (-1) ^ ((N : ℤ) - 1) * (chi N n)⁻¹ * (innerSum N n : ℂ) := by
  have h := kpoint_clasp hN hn
  have hp := kpoint_prefactor hN
  change vdvClasp (rootPoint N) N n = _ at h
  change rootPoint N ^ _ = _ at hp
  rw [vdvClasp_eq (kpt_ne_zero N), ← hp, zpow_add₀ (kpt_ne_zero N), whiteheadLinkPhase_eq] at h
  have h1 : rootPoint N ^ ((N : ℤ) * ((N : ℤ) - 1)) = (-1) ^ ((N : ℤ) - 1) := by
    rw [zpow_mul, kpt_pow_self hN]
  rw [h1] at h
  have h2 := zpow_ne_zero ((N : ℤ) ^ 2 - 1) (kpt_ne_zero N)
  refine mul_left_cancel₀ h2 (h.trans ?_)
  unfold innerSum
  ring

end QOU.Knot.WhiteheadChain
