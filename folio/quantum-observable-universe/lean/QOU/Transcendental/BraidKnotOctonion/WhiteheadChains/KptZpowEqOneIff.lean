import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `kpt_zpow_eq_one_iff`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 kpt_zpow_eq_one_iff
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

theorem kpt_zpow_eq_one_iff {N : ℕ} (hN : 1 ≤ N) (m : ℤ) :
    rootPoint N ^ (2 * m) = 1 ↔ (N : ℤ) ∣ m := by
  have hN0 : (N : ℝ) ≠ 0 := by positivity
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN0
  unfold rootPoint
  rw [kpoint_zpow, Complex.exp_eq_one_iff]
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨k, ?_⟩
    push_cast at hk
    field_simp at hk
    have : (m : ℂ) = N * k := by linear_combination hk
    exact_mod_cast this
  · rintro ⟨k, rfl⟩
    refine ⟨k, ?_⟩
    push_cast; field_simp

end QOU.Knot.WhiteheadChain
