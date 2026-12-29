import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ChiNeZero
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TwistKpt
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.ClaspsKpt
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.BeltFusedKpt

/-!
# Whitehead chains: `chainJones_kpt`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 chainJones_kpt
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

/-- The common part of the evaluation, for every `b`. -/
theorem chainJones_kpt {N : ℕ} (hN : 1 ≤ N) (a : ℤ) (b c d : ℕ) :
    chainJones (rootPoint N) N a b c d
      = phi N c d * ∑ n ∈ Finset.range N, ((2 * n + 1 : ℕ) : ℂ) * belt (rootPoint N) N n ^ (b - 1)
          * chi N n ^ (4 * a - c + d) * (innerSum N n : ℂ) ^ (c + d) := by
  unfold chainJones
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn' := Finset.mem_range.mp hn
  rw [beltFused_kpt hN, twist_kpt hN, mul_assoc, clasps_kpt hN hn', ← zpow_mul]
  rw [show 4 * a - (c : ℤ) + d = 4 * a + ((d : ℤ) - c) by ring, zpow_add₀ (chi_ne_zero N n)]
  ring

end QOU.Knot.WhiteheadChain
