import QOU.Transcendental.MathlibExt.PowerStateIntegral.SeriesDefs
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# A majorant for the series of residues

One step of `PowerStateIntegral.lean`.

Near `z = 1` the factors are bounded by a constant times `|q|ʲ`, so the quotient of two consecutive bounds tends to `0`.

Archimedean step: T3 resSer_majorant
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The terms are holomorphic near `z = 1`, with a summable bound that is uniform for bounded `X` and `|q| ≤ q₁ < 1`. -/
theorem resSer_majorant {a : ℕ} (ha : a ≠ 0) {q₁ : ℝ} (hq₁ : q₁ < 1) : ∃ r > 0,
    (∀ q : ℂ, ‖q‖ ≤ q₁ → ∀ z ∈ Metric.ball (1 : ℂ) r, ∀ j : ℕ, 1 - q ^ (j + 1) * z ≠ 0) ∧
    ∀ R : ℝ, ∃ u : ℕ → ℝ, Summable u ∧ ∀ q X z : ℂ, ‖q‖ ≤ q₁ → ‖X‖ ≤ R → z ∈ Metric.ball (1 : ℂ) r →
      ∀ m, ‖X ^ m * resCoef a q z m‖ ≤ u m := by
  have low : ∀ q : ℂ, ‖q‖ ≤ q₁ → ∀ z ∈ Metric.ball (1 : ℂ) ((1 - q₁) / 2), ∀ j : ℕ,
      (1 - q₁) / 2 ≤ ‖1 - q ^ (j + 1) * z‖ := by
    intro q hq z hz j
    have q0 := norm_nonneg q
    have h1 : ‖z‖ ≤ 1 + (1 - q₁) / 2 := by
      have := norm_add_le (z - 1) 1
      rw [sub_add_cancel, norm_one] at this
      have hz' : ‖z - 1‖ < (1 - q₁) / 2 := by simpa [dist_eq_norm] using hz
      linarith
    have h2 : ‖q ^ (j + 1) * z‖ ≤ q₁ * (1 + (1 - q₁) / 2) := by
      rw [norm_mul, norm_pow]
      refine mul_le_mul ?_ h1 (norm_nonneg _) (q0.trans hq)
      exact (pow_le_of_le_one q0 (hq.trans hq₁.le) j.succ_ne_zero).trans hq
    have h3 := norm_sub_norm_le (1 : ℂ) (q ^ (j + 1) * z)
    rw [norm_one] at h3
    nlinarith
  have d0 : 0 < (1 - q₁) / 2 := by linarith
  refine ⟨(1 - q₁) / 2, d0, fun q hq z hz j => norm_pos_iff.1 (d0.trans_le (low q hq z hz j)), fun R => ?_⟩
  obtain ⟨K, hK⟩ : ∃ K, K = 2 ^ a / ((1 - q₁) / 2) ^ 3 := ⟨_, rfl⟩
  have K0 : 0 ≤ K := by rw [hK]; positivity
  obtain ⟨p, hp⟩ : ∃ p, p = |q₁| := ⟨_, rfl⟩
  have p0 : 0 ≤ p := hp ▸ abs_nonneg _
  by_cases neg : q₁ < 0
  · exact ⟨0, summable_zero, fun q _ _ hq => absurd ((norm_nonneg q).trans hq) (not_le.2 neg)⟩
  have hq : p < 1 := by rw [hp, abs_of_nonneg (not_lt.1 neg)]; exact hq₁
  refine ⟨fun m => |R| ^ m * ∏ j ∈ Finset.range m, (K * p ^ (j + 1)), ?_, fun q X z hqq hX hz m => ?_⟩
  · -- the ratio of consecutive terms tends to `0`
    have t : Tendsto (fun m : ℕ => |R| * (K * p ^ (m + 1))) atTop (𝓝 0) := by
      have := ((tendsto_pow_atTop_nhds_zero_of_lt_one p0 hq).comp (tendsto_add_atTop_nat 1)).const_mul (|R| * K)
      simpa [mul_assoc, Function.comp_def] using this
    refine summable_of_ratio_norm_eventually_le (r := 1 / 2) (by norm_num) ?_
    filter_upwards [t.eventually (gt_mem_nhds (by norm_num : (0 : ℝ) < 1 / 2))] with m hm
    rw [Finset.prod_range_succ, pow_succ,
      show |R| ^ m * |R| * ((∏ j ∈ Finset.range m, (K * p ^ (j + 1))) * (K * p ^ (m + 1))) =
        |R| * (K * p ^ (m + 1)) * (|R| ^ m * ∏ j ∈ Finset.range m, (K * p ^ (j + 1))) by ring, norm_mul]
    refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
    rw [Real.norm_of_nonneg (by positivity)]
    exact hm.le
  · have hqp : ‖q‖ ≤ p := hqq.trans (hp ▸ le_abs_self _)
    rw [norm_mul, norm_pow, resCoef, norm_prod]
    refine mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) (hX.trans (le_abs_self R)) m)
      (Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun j _ => ?_)
      (Finset.prod_nonneg fun _ _ => norm_nonneg _) (by positivity)
    have h1 : ‖z‖ ≤ 2 := by
      have := norm_add_le (z - 1) 1
      rw [sub_add_cancel, norm_one] at this
      have hz' : ‖z - 1‖ < (1 - q₁) / 2 := by simpa [dist_eq_norm] using hz
      linarith [(norm_nonneg q).trans hqq]
    rw [norm_div, norm_mul, norm_pow, norm_neg, norm_pow, norm_pow, hK, div_mul_eq_mul_div]
    refine div_le_div₀ (by positivity) (mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) h1 a)
      ((pow_le_pow_of_le_one (norm_nonneg _) (hqp.trans hq.le) (Nat.le_mul_of_pos_right _ (Nat.pos_of_ne_zero ha))).trans
        (pow_le_pow_left₀ (norm_nonneg _) hqp _))
      (by positivity) (by positivity)) (pow_pos d0 3) (pow_le_pow_left₀ d0.le (low q hqq z hz j) 3)

end Complex.Faddeev
