import QOU.Transcendental.MathlibExt.DilogReflection

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`: `LiTwo_eq_powerSeries`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

/-- The `LiTwo` power series in Abel-normalized form: `Li₂(x) = ∑ₙ (1/n²)·xⁿ`
    (the `n = 0` term vanishes since `1/0² = 0`). -/
theorem LiTwo_eq_powerSeries {x : ℝ} (hx : |x| < 1) :
    ∑' n : ℕ, (1 / (n : ℝ) ^ 2) * x ^ n = LiTwo x := by
  rw [LiTwo]
  have hsum : Summable (fun n : ℕ => (1 / (n : ℝ) ^ 2) * x ^ n) := by
    refine Summable.of_norm_bounded
      (summable_geometric_of_lt_one (abs_nonneg x) hx) (fun n => ?_)
    rw [Real.norm_eq_abs, abs_mul, abs_pow]
    rcases Nat.eq_zero_or_pos n with hn | hn
    · subst hn; simp
    · have hcoef : |1 / (n : ℝ) ^ 2| ≤ 1 := by
        rw [abs_of_nonneg (by positivity), div_le_one (by positivity)]
        have : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
        nlinarith
      calc |1 / (n : ℝ) ^ 2| * |x| ^ n ≤ 1 * |x| ^ n := by gcongr
        _ = |x| ^ n := one_mul _
  rw [hsum.tsum_eq_zero_add]
  have h0 : (1 / ((0 : ℕ) : ℝ) ^ 2) * x ^ (0 : ℕ) = 0 := by simp
  rw [h0, zero_add]
  refine tsum_congr (fun n => ?_)
  push_cast
  ring

end DilogReflection
