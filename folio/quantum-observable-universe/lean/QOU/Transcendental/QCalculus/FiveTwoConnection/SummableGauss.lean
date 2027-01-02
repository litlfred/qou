import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The majorant is summable

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 summable_gauss
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

/-- `∑ ρ^{n(n-1)/2} Kⁿ (n+1)²` converges for `ρ < 1`. -/
theorem summable_gauss {ρ : ℝ} (hρ : 0 ≤ ρ) (h1 : ρ < 1) {K : ℝ} (hK : 0 ≤ K) :
    Summable fun n : ℕ => ρ ^ (n * (n - 1) / 2) * K ^ n * ((n : ℝ) + 1) ^ 2 := by
  have t : Tendsto (fun n : ℕ => 4 * K * ρ ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hρ h1).const_mul (4 * K)
  refine summable_of_ratio_norm_eventually_le (r := 1 / 2) (by norm_num) ?_
  filter_upwards [t.eventually (gt_mem_nhds (by norm_num : (0 : ℝ) < 1 / 2))] with n hn
  have e : (n + 1) * (n + 1 - 1) / 2 = n * (n - 1) / 2 + n := by
    rcases n with _ | n
    · rfl
    · rw [show (n + 1 + 1) * (n + 1 + 1 - 1) = (n + 1) * (n + 1 - 1) + (n + 1) * 2 by simp; ring,
        Nat.add_mul_div_right _ _ two_pos]
  rw [Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg (by positivity), e, pow_add, pow_succ]
  have s : (((n + 1 : ℕ) : ℝ) + 1) ^ 2 ≤ 4 * ((n : ℝ) + 1) ^ 2 := by push_cast; nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  have p : 0 ≤ ρ ^ (n * (n - 1) / 2) * K ^ n := by positivity
  calc _ = ρ ^ (n * (n - 1) / 2) * K ^ n * (K * ρ ^ n) * (((n + 1 : ℕ) : ℝ) + 1) ^ 2 := by ring
    _ ≤ ρ ^ (n * (n - 1) / 2) * K ^ n * (K * ρ ^ n) * (4 * ((n : ℝ) + 1) ^ 2) := by gcongr
    _ = (4 * K * ρ ^ n) * (ρ ^ (n * (n - 1) / 2) * K ^ n * ((n : ℝ) + 1) ^ 2) := by ring
    _ ≤ _ := by gcongr

end QOU.QCalculus.FiveTwoConnection
