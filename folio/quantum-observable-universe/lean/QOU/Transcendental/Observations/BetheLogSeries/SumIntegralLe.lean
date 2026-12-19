import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.DiffBound
import QOU.Transcendental.Observations.BetheLogSeries.ContDiff

/-!
# 1S Bethe-log series: `sum_integral_le`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T3 sum_integral_le
-/

namespace QOU.Observations.BetheLogSeries

open Finset Real intervalIntegral

set_option maxHeartbeats 1000000 in
theorem sum_integral_le {ε : ℝ} (hε0 : 0 ≤ ε) (hε1 : ε ≤ 1 / 2) (N : ℕ) :
    ∑ n ∈ range N, ∫ y in (0:ℝ)..ε, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y| ≤ 2304 * ε := by
  have qq_bounds : ∀ {y : ℝ} (hy0 : 0 ≤ y) (hy1 : y ≤ 1 / 2), 0 ≤ qq y ∧ y ≤ 1 - qq y := by
      intro y hy0 hy1
      have a : 0 < 1 + y := by linarith
      refine ⟨by unfold qq; positivity, ?_⟩
      have : 1 - qq y = 4 * y / (1 + y) ^ 2 := by unfold qq; field_simp; ring
      rw [this, le_div_iff₀ (by positivity)]
      have : (1 + y) ^ 2 ≤ 4 := by nlinarith
      nlinarith

  have geom_part : ∀ {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) (N : ℕ), ∑ n ∈ range N, r ^ (n + 1) ≤ 1 / (1 - r) := by
      intro r h0 h1 N
      have hs : HasSum (fun n : ℕ => r ^ n) (1 - r)⁻¹ := hasSum_geometric_of_lt_one h0 h1
      calc ∑ n ∈ range N, r ^ (n + 1) ≤ ∑ n ∈ range N, r ^ n := by
            exact sum_le_sum fun n _ => pow_le_pow_of_le_one h0 h1.le (Nat.le_succ n)
        _ ≤ (1 - r)⁻¹ := sum_le_hasSum _ (fun i _ => pow_nonneg h0 i) hs
        _ = 1 / (1 - r) := by rw [one_div]

  have arith_geom_part : ∀ {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) (N : ℕ), ∑ n ∈ range N, ((n : ℝ) + 1) * r ^ (n + 1) ≤ 1 / (1 - r) ^ 2 := by
      intro r h0 h1 N
      have hs : HasSum (fun n : ℕ => (n : ℝ) * r ^ n) (r / (1 - r) ^ 2) :=
        hasSum_coe_mul_geometric_of_norm_lt_one (by rw [Real.norm_eq_abs, abs_of_nonneg h0]; exact h1)
      have e : ∑ n ∈ range N, ((n : ℝ) + 1) * r ^ (n + 1) = ∑ m ∈ range (N + 1), (m : ℝ) * r ^ m := by
        rw [sum_range_succ']; simp
      rw [e]
      have hp : 0 < 1 - r := by linarith
      calc ∑ m ∈ range (N + 1), (m : ℝ) * r ^ m ≤ r / (1 - r) ^ 2 :=
            sum_le_hasSum _ (fun i _ => mul_nonneg (Nat.cast_nonneg i) (pow_nonneg h0 i)) hs
        _ ≤ 1 / (1 - r) ^ 2 := by gcongr

  have weighted_sum_le : ∀ {y : ℝ} (hy0 : 0 ≤ y) (hy1 : y ≤ 1 / 2) (N : ℕ), ∑ n ∈ range N, qq y ^ (n + 1) * (y + y ^ 2 + ((n : ℝ) + 1) * y ^ 3) ≤ 3 := by
      intro y hy0 hy1 N
      rcases eq_or_lt_of_le hy0 with h | hy
      · subst h; simp
      obtain ⟨q0, hq⟩ := qq_bounds hy0 hy1
      have q1 : qq y < 1 := by linarith
      have hp : 0 < 1 - qq y := by linarith
      have e : ∑ n ∈ range N, qq y ^ (n + 1) * (y + y ^ 2 + ((n : ℝ) + 1) * y ^ 3)
          = (y + y ^ 2) * ∑ n ∈ range N, qq y ^ (n + 1)
            + y ^ 3 * ∑ n ∈ range N, ((n : ℝ) + 1) * qq y ^ (n + 1) := by
        rw [mul_sum, mul_sum, ← sum_add_distrib]; congr 1; ext n; ring
      rw [e]
      have s1 := geom_part q0 q1 N
      have s2 := arith_geom_part q0 q1 N
      have b1 : 1 / (1 - qq y) ≤ 1 / y := one_div_le_one_div_of_le hy hq
      have b2 : 1 / (1 - qq y) ^ 2 ≤ 1 / y ^ 2 :=
        one_div_le_one_div_of_le (by positivity) (pow_le_pow_left₀ hy0 hq 2)
      have t1 : (y + y ^ 2) * ∑ n ∈ range N, qq y ^ (n + 1) ≤ (y + y ^ 2) * (1 / y) :=
        mul_le_mul_of_nonneg_left (s1.trans b1) (by positivity)
      have t2 : y ^ 3 * ∑ n ∈ range N, ((n : ℝ) + 1) * qq y ^ (n + 1) ≤ y ^ 3 * (1 / y ^ 2) :=
        mul_le_mul_of_nonneg_left (s2.trans b2) (by positivity)
      have c1 : (y + y ^ 2) * (1 / y) = 1 + y := by field_simp
      have c2 : y ^ 3 * (1 / y ^ 2) = y := by field_simp
      linarith
  rw [← integral_finset_sum (fun n _ => (cont_diff n hε0 hε1).intervalIntegrable)]
  have hc : ContinuousOn (fun y => ∑ n ∈ range N, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y|)
      (Set.uIcc 0 ε) := continuousOn_finset_sum _ (fun n _ => cont_diff n hε0 hε1)
  calc ∫ y in (0:ℝ)..ε, ∑ n ∈ range N, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y|
      ≤ ∫ y in (0:ℝ)..ε, (2304 : ℝ) := by
        apply integral_mono_on hε0 hc.intervalIntegrable intervalIntegral.intervalIntegrable_const
        intro y hy
        calc ∑ n ∈ range N, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y|
            ≤ ∑ n ∈ range N, 768 * (qq y ^ (n + 1) * (y + y ^ 2 + ((n : ℝ) + 1) * y ^ 3)) :=
              sum_le_sum fun n _ => diff_bound n hy.1 (hy.2.trans hε1)
          _ = 768 * ∑ n ∈ range N, qq y ^ (n + 1) * (y + y ^ 2 + ((n : ℝ) + 1) * y ^ 3) := by
              rw [mul_sum]
          _ ≤ 768 * 3 := by gcongr; exact weighted_sum_le hy.1 (hy.2.trans hε1) N
          _ = 2304 := by norm_num
    _ = 2304 * ε := by simp; ring

end QOU.Observations.BetheLogSeries
