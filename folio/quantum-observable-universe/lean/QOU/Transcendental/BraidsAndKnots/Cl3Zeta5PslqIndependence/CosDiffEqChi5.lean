import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence.CosEightPiDivFive
import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence

/-!
# `Cl3Zeta5PslqIndependence`, step 5 of 7: `cos_diff_eq_chi5`

Split from `QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 cos_diff_eq_chi5
-/

namespace QOU.BraidKnot.Cl3Zeta5PslqIndependence

open Real

/-- **The coefficient identity.**  For every `m`,
`cos(2πm/5) − cos(4πm/5) = (√5/2)·χ₅(m)`. -/
theorem cos_diff_eq_chi5 (m : ℕ) :
    Real.cos ((m : ℝ) * (2 * π / 5)) - Real.cos ((m : ℝ) * (4 * π / 5))
      = Real.sqrt 5 / 2 * chi5 m := by
  obtain ⟨k, r, hr, rfl⟩ : ∃ k r, r < 5 ∧ m = 5 * k + r :=
    ⟨m / 5, m % 5, Nat.mod_lt _ (by norm_num), (Nat.div_add_mod m 5).symm⟩
  have e1 : ((5 * k + r : ℕ) : ℝ) * (2 * π / 5) = (r : ℝ) * (2 * π / 5) + (k : ℕ) * (2 * π) := by
    push_cast; ring
  have e2 : ((5 * k + r : ℕ) : ℝ) * (4 * π / 5)
      = (r : ℝ) * (4 * π / 5) + ((2 * k : ℕ) : ℝ) * (2 * π) := by
    push_cast; ring
  rw [e1, e2, Real.cos_add_nat_mul_two_pi, Real.cos_add_nat_mul_two_pi]
  have hmod : (5 * k + r) % 5 = r := by omega
  unfold chi5
  rw [hmod]
  interval_cases r
  · simp
  · simp only [Nat.cast_one, one_mul, cos_two_pi_div_five, cos_four_pi_div_five]
    norm_num; ring
  · have a : (2 : ℝ) * (2 * π / 5) = 4 * π / 5 := by ring
    have b : (2 : ℝ) * (4 * π / 5) = 8 * π / 5 := by ring
    simp only [Nat.cast_ofNat, a, b, cos_four_pi_div_five, cos_eight_pi_div_five]
    norm_num; ring
  · have a : (3 : ℝ) * (2 * π / 5) = 6 * π / 5 := by ring
    have b : (3 : ℝ) * (4 * π / 5) = 2 * π / 5 + (1 : ℕ) * (2 * π) := by push_cast; ring
    simp only [Nat.cast_ofNat, a, b, Real.cos_add_nat_mul_two_pi, cos_six_pi_div_five,
      cos_two_pi_div_five]
    norm_num; ring
  · have a : (4 : ℝ) * (2 * π / 5) = 8 * π / 5 := by ring
    have b : (4 : ℝ) * (4 * π / 5) = 6 * π / 5 + (1 : ℕ) * (2 * π) := by push_cast; ring
    simp only [Nat.cast_ofNat, a, b, Real.cos_add_nat_mul_two_pi, cos_eight_pi_div_five,
      cos_six_pi_div_five]
    norm_num; ring

end QOU.BraidKnot.Cl3Zeta5PslqIndependence
