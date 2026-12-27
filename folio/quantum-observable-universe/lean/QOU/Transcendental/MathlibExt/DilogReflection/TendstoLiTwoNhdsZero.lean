import QOU.Transcendental.MathlibExt.DilogReflection.NormLiTwoTermLe

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`:
`tendsto_LiTwo_nhds_zero`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

set_option maxHeartbeats 800000 in
/-- **Continuity of the dilogarithm at 0**:  `Li₂(x) → 0` as `x → 0`.  Squeeze
    against `|x|/(1-|x|)` using `‖Li₂ x‖ ≤ ∑ₖ |x|ᵏ⁺¹ = |x|/(1-|x|)`. -/
theorem tendsto_LiTwo_nhds_zero : Tendsto LiTwo (𝓝 (0 : ℝ)) (𝓝 0) := by
  have hbound : ∀ᶠ x in 𝓝 (0 : ℝ), ‖LiTwo x‖ ≤ |x| / (1 - |x|) := by
    filter_upwards [Metric.ball_mem_nhds (0 : ℝ) (by norm_num : (0 : ℝ) < 1 / 2)] with x hx
    rw [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs] at hx
    have hx1 : |x| < 1 := by linarith
    have hsummG : Summable (fun k : ℕ => |x| ^ (k + 1)) := by
      simpa [pow_succ] using (summable_geometric_of_lt_one (abs_nonneg x) hx1).mul_right |x|
    have hsummN : Summable (fun k : ℕ => ‖x ^ (k + 1) / ((k : ℝ) + 1) ^ 2‖) :=
      Summable.of_nonneg_of_le (fun k => norm_nonneg _) (fun k => norm_LiTwo_term_le k) hsummG
    rw [LiTwo]
    calc ‖∑' k : ℕ, x ^ (k + 1) / ((k : ℝ) + 1) ^ 2‖
        ≤ ∑' k : ℕ, ‖x ^ (k + 1) / ((k : ℝ) + 1) ^ 2‖ := norm_tsum_le_tsum_norm hsummN
      _ ≤ ∑' k : ℕ, |x| ^ (k + 1) :=
          Summable.tsum_le_tsum (fun k => norm_LiTwo_term_le k) hsummN hsummG
      _ = |x| / (1 - |x|) := by
          have hfactor : ∑' k : ℕ, |x| ^ (k + 1) = |x| * ∑' k : ℕ, |x| ^ k := by
            rw [← tsum_mul_left]; exact tsum_congr (fun k => by rw [pow_succ'])
          rw [hfactor, tsum_geometric_of_lt_one (abs_nonneg x) hx1, div_eq_mul_inv]
  have hg : Tendsto (fun x : ℝ => |x| / (1 - |x|)) (𝓝 (0 : ℝ)) (𝓝 0) := by
    have hcont : Tendsto (fun x : ℝ => |x| / (1 - |x|)) (𝓝 0)
        (𝓝 (|(0 : ℝ)| / (1 - |(0 : ℝ)|))) :=
      (continuous_abs.tendsto 0).div ((continuous_const.sub continuous_abs).tendsto 0)
        (by norm_num)
    simpa using hcont
  exact squeeze_zero_norm' hbound hg

end DilogReflection
