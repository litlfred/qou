import QOU.Transcendental.Observations.QCollatzConvergence.SeriesHolomorphic
import QOU.Transcendental.Observations.QCollatzConvergence.Growth
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Analytic.Uniqueness

/-!
# The inner region: a `q`-Collatz orbit contracts backwards

After `n` backward steps, `F 0` is a partial sum of the series plus a remainder that contains `F n`.
Near `q = -1` the remainder tends to `0` (`growth`), so `F 0` equals the series there. Both sides are
holomorphic on the inner region, which is connected, so they agree on all of it. The series is
dominated by a geometric one, which bounds `F 0`.

Archimedean step: T2 `backward`.
-/

open Complex Filter Topology

namespace QOU.Transcendental.Observations.QCollatz

/-- **Backward contraction.** On the inner region the value of the orbit at its start is bounded
by a constant that does not depend on the orbit. -/
theorem backward (F : ℕ → ℂ → ℂ) (hF : ∀ j, Differentiable ℂ (F j)) (w : ℕ → Bool) {S : ℂ → ℂ}
    (hS : Differentiable ℂ S)
    (h : ∀ j q, if w j then (q + 1) * F (j + 1) q = (q ^ 2 + q + 1) * F j q + S q
      else (q + 1) * F (j + 1) q = F j q)
    {q : ℂ} (hq : q ∈ U) {κ B : ℝ} (hκ : 0 < κ) (hκ1 : κ ≤ 1)
    (h1 : ‖q + 1‖ ≤ 1 - κ) (h2 : ‖q + 1‖ ≤ (1 - κ) * ‖q ^ 2 + q + 1‖)
    (hB : 0 ≤ B) (h3 : ‖S q‖ ≤ B * ‖q ^ 2 + q + 1‖) : κ * ‖F 0 q‖ ≤ B := by
  have unroll : ∀ z : ℂ, z ^ 2 + z + 1 ≠ 0 → ∀ n : ℕ,
      F 0 z = ∑ k ∈ Finset.range n, term w S k z
        + (∏ i ∈ Finset.range n, g w i z) * F n z := by
    intro z hz n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ, Finset.prod_range_succ, ih, term, add_assoc]
      congr 1
      have := h n z
      cases hw : w n <;> simp only [g, hw, ite_true, ite_false, Bool.false_eq_true] at this ⊢
      · rw [← this]; ring
      · have e : F n z = ((z + 1) * F (n + 1) z - S z) / (z ^ 2 + z + 1) := by
          rw [eq_div_iff hz, this]; ring
        rw [e]; ring
  have heq : Set.EqOn (F 0) (fun q => ∑' k, term w S k q) U := by
    refine AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq (z₀ := -1)
      ((hF 0).differentiableOn.analyticOnNhd inner_region.1)
      ((differentiableOn_series w hS).analyticOnNhd inner_region.1)
      (inner_region.2.2.1.isPathConnected inner_region.2.1).isConnected.isPreconnected inner_region.2.1 ?_
    obtain ⟨K, hK0, hK⟩ := growth F hF w hS h
    filter_upwards [Metric.ball_mem_nhds (-1 : ℂ) (by norm_num : (0 : ℝ) < 1 / 64)] with z hz
    have hz' : ‖z + 1‖ < 1 / 64 := by simpa [dist_eq_norm] using hz
    have hs : 1 / 2 ≤ ‖z ^ 2 + z + 1‖ := by
      have e : (1 : ℂ) = (z ^ 2 + z + 1) + ((z + 1) - (z + 1) ^ 2) := by ring
      have := norm_add_le (z ^ 2 + z + 1) ((z + 1) - (z + 1) ^ 2)
      rw [← e, norm_one] at this
      have h4 := norm_sub_le (z + 1) ((z + 1) ^ 2)
      rw [norm_pow] at h4
      nlinarith [norm_nonneg (z + 1)]
    have hs0 : 0 < ‖z ^ 2 + z + 1‖ := by linarith
    have r1 : ‖z + 1‖ ≤ 1 / 32 := by linarith
    have r2 : ‖z + 1‖ ≤ 1 / 32 * ‖z ^ 2 + z + 1‖ := by linarith
    have hsum : Summable fun k => term w S k z := by
      refine Summable.of_norm_bounded (g := fun k => (2 * ‖S z‖) * (1 / 32 : ℝ) ^ k)
        ((summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _) fun k => ?_
      exact (series_bound hs0 r1 r2).2 S k _ (by positivity) (by nlinarith [norm_nonneg (S z)])
    have hlim := hsum.hasSum.tendsto_sum_nat
    have hlim0 : Tendsto (fun n => (∏ i ∈ Finset.range n, g w i z) * F n z) atTop (𝓝 0) := by
      refine squeeze_zero_norm (a := fun n => K * (1 / 4 : ℝ) ^ n) (fun n => ?_) ?_
      · rw [norm_mul, norm_prod]
        have a1 : ∏ i ∈ Finset.range n, ‖g w i z‖ ≤ (1 / 32 : ℝ) ^ n := by
          calc _ ≤ ∏ _i ∈ Finset.range n, (1 / 32 : ℝ) :=
              Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun _ _ => (series_bound hs0 r1 r2).1 _
            _ = _ := by simp
        have a2 := hK n z (by simp only [Metric.mem_closedBall, dist_eq_norm]; simp; linarith)
        calc _ ≤ (1 / 32 : ℝ) ^ n * (K * 8 ^ n) :=
              mul_le_mul a1 a2 (norm_nonneg _) (by positivity)
          _ = K * (1 / 4 : ℝ) ^ n := by
              rw [show (1 / 4 : ℝ) = 1 / 32 * 8 by norm_num, mul_pow]; ring
      · simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 4)
          (by norm_num)).const_mul K
    have hz3 : z ^ 2 + z + 1 ≠ 0 := norm_pos_iff.1 hs0
    have hc : Tendsto (fun _ : ℕ => F 0 z) atTop (𝓝 (∑' k, term w S k z + 0)) := by
      refine (hlim.add hlim0).congr fun n => ?_
      exact (unroll z hz3 n).symm
    simpa using tendsto_nhds_unique tendsto_const_nhds hc
  have h0 : 0 < ‖q ^ 2 + q + 1‖ := (norm_nonneg _).trans_lt hq.2
  have hs := (summable_geometric_of_lt_one (by linarith : 0 ≤ 1 - κ) (by linarith)).mul_left B
  have := tsum_of_norm_bounded hs.hasSum
    (fun k => (series_bound (w := w) h0 h1 h2).2 S k B hB h3)
  rw [heq hq]
  rw [tsum_mul_left, tsum_geometric_of_lt_one (by linarith) (by linarith), sub_sub_cancel] at this
  calc _ ≤ κ * (B * κ⁻¹) := by gcongr
    _ = B := by field_simp

end QOU.Transcendental.Observations.QCollatz
