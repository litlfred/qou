import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `twist_kpt`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 twist_kpt
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

theorem twist_kpt {N : ℕ} (hN : 1 ≤ N) (n : ℕ) : twist (rootPoint N) n = chi N n ^ (4 : ℤ) := by
  have hN0 : (N : ℝ) ≠ 0 := by positivity
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN0
  unfold twist rootPoint chi
  rw [kpoint_zpow, ← Complex.exp_int_mul]
  have h := exp_two_pi_int (n : ℤ) _ rfl
  rw [← mul_one (Complex.exp ((4 : ℤ) * _)), ← h, ← Complex.exp_add]
  congr 1
  push_cast
  field_simp
  ring

end QOU.Knot.WhiteheadChain
