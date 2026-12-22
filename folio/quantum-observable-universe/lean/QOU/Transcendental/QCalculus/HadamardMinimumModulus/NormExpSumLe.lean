import QOU.Transcendental.QCalculus.HadamardMinimumModulus

/-!
# `HadamardMinimumModulus`, step 2 of 15: `norm_expSum_le`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_expSum_le
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

/-- `‖Sₚ(w)‖ ≤ p · 2^p · ‖w‖^p` for `‖w‖ ≥ 1/2`. -/
theorem norm_expSum_le (p : ℕ) {w : ℂ} (hw : 1 / 2 ≤ ‖w‖) :
    ‖expSum p w‖ ≤ p * 2 ^ p * ‖w‖ ^ p := by
  unfold expSum
  refine (norm_sum_le _ _).trans ?_
  have hterm : ∀ k ∈ Finset.range p, ‖w ^ (k + 1) / ((k : ℂ) + 1)‖ ≤ 2 ^ p * ‖w‖ ^ p := by
    intro k hk
    have hk' : k + 1 ≤ p := Finset.mem_range.mp hk
    have hkc : ((k : ℂ) + 1) = ((k + 1 : ℕ) : ℂ) := by push_cast; ring
    rw [hkc, norm_div, Complex.norm_natCast, norm_pow]
    have hk1 : (1 : ℝ) ≤ ((k + 1 : ℕ) : ℝ) := by exact_mod_cast Nat.succ_pos k
    calc ‖w‖ ^ (k + 1) / ((k + 1 : ℕ) : ℝ) ≤ ‖w‖ ^ (k + 1) :=
          div_le_self (by positivity) hk1
      _ ≤ 2 ^ p * ‖w‖ ^ p := pow_le_two_pow_mul_pow hw hk'
  calc ∑ k ∈ Finset.range p, ‖w ^ (k + 1) / ((k : ℂ) + 1)‖
      ≤ ∑ _k ∈ Finset.range p, 2 ^ p * ‖w‖ ^ p := Finset.sum_le_sum hterm
    _ = p * 2 ^ p * ‖w‖ ^ p := by simp; ring

end QOU.Mathlib.HadamardMinimumModulus
