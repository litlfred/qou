import QOU.Transcendental.Observations.BetheLogSeries

/-!
# 1S Bethe-log series: `termwise_on_eps`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T2 termwise_on_eps
-/

namespace QOU.Observations.BetheLogSeries

open MeasureTheory intervalIntegral

set_option maxHeartbeats 1000000 in
/-- Term-by-term integration of the 1S series on `[ε, 1]` (`ε > 0`), `k ≥ 2`. -/
theorem termwise_on_eps {ε : ℝ} (hε : 0 < ε) (hε1 : ε ≤ 1) :
    HasSum (fun n => ∫ y in ε..1, f1S n y) (∫ y in ε..1, ∑' n, f1S n y) := by
  have ratio_le : ∀ {ε y : ℝ} (hε : 0 < ε) (hy : ε ≤ y), (1 - y) / (1 + y) ≤ (1 - ε) / (1 + ε) := by
      intro ε y hε hy
      rw [div_le_div_iff₀ (by linarith) (by linarith)]; nlinarith

  have f1S_bound : ∀ {ε y : ℝ} (hε : 0 < ε) (hy : y ∈ Set.Icc ε 1) (n : ℕ), ‖f1S n y‖ ≤ 32 * (2 * (n : ℝ) + 6) * (((1 - ε) / (1 + ε)) ^ 2) ^ n := by
      intro ε y hε hy n
      obtain ⟨h1, h2⟩ := hy
      have y0 : 0 ≤ y := by linarith
      have hr0 : 0 ≤ (1 - y) / (1 + y) := div_nonneg (by linarith) (by linarith)
      have hr : (1 - y) / (1 + y) ≤ (1 - ε) / (1 + ε) := ratio_le hε h1
      have hpow : ((1 - y) / (1 + y)) ^ (2 * n) ≤ (((1 - ε) / (1 + ε)) ^ 2) ^ n := by
        rw [← pow_mul]; exact pow_le_pow_left₀ hr0 hr _
      have hq0 : 0 ≤ ((1 - y) / (1 + y)) ^ (2 * n) := pow_nonneg hr0 _
      have hd : (n : ℝ) + 1 ≤ n + 2 - y := by linarith
      have hfrac0 : 0 ≤ ((n : ℝ) + 2) / (n + 2 - y) := div_nonneg (by positivity) (by linarith)
      have hfrac : ((n : ℝ) + 2) / (n + 2 - y) ≤ 2 := by
        rw [div_le_iff₀ (by linarith)]; nlinarith
      have hs0 : 0 ≤ 1 - y ^ 2 := by nlinarith
      have hs1 : 1 - y ^ 2 ≤ 1 := by nlinarith
      have hP : |y ^ 2 - 2 * ((n : ℝ) + 2) * y + 1| ≤ 2 * (n : ℝ) + 6 := by
        have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
        rw [abs_le]; constructor <;> nlinarith
      have hden : 1 ≤ (1 + y) ^ 8 := one_le_pow₀ (by linarith)
      rw [Real.norm_eq_abs, f1S, abs_div, abs_of_pos (by positivity : (0:ℝ) < (1 + y) ^ 8)]
      rw [div_le_iff₀ (by positivity)]
      rw [abs_mul, abs_mul, abs_mul, abs_mul, abs_of_nonneg hfrac0, abs_of_nonneg hs0,
        abs_of_nonneg hq0, abs_of_pos (by norm_num : (0:ℝ) < 16)]
      have hρ0 : 0 ≤ (((1 - ε) / (1 + ε)) ^ 2) ^ n := by positivity
      calc 16 * (((n:ℝ) + 2) / (n + 2 - y)) * (1 - y ^ 2) * ((1 - y) / (1 + y)) ^ (2 * n)
            * |y ^ 2 - 2 * (n + 2) * y + 1|
          ≤ 16 * 2 * 1 * (((1 - ε) / (1 + ε)) ^ 2) ^ n * (2 * n + 6) := by gcongr
        _ ≤ 32 * (2 * n + 6) * (((1 - ε) / (1 + ε)) ^ 2) ^ n * (1 + y) ^ 8 := by
            have : 0 ≤ 32 * (2 * (n:ℝ) + 6) * (((1 - ε) / (1 + ε)) ^ 2) ^ n := by positivity
            nlinarith

  have bound_summable : ∀ {ε : ℝ} (hε : 0 < ε), Summable fun n : ℕ => 32 * (2 * (n : ℝ) + 6) * (((1 - ε) / (1 + ε)) ^ 2) ^ n := by
      intro ε hε
      set ρ := ((1 - ε) / (1 + ε)) ^ 2
      have hρ : ‖ρ‖ < 1 := by
        have habs : |(1 - ε) / (1 + ε)| < 1 := by
          rw [abs_lt, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]; constructor <;> linarith
        rw [Real.norm_eq_abs, abs_pow]
        calc |(1 - ε) / (1 + ε)| ^ 2 < 1 ^ 2 := by gcongr
          _ = 1 := one_pow _
      have h1 : Summable fun n : ℕ => (n : ℝ) * ρ ^ n := by
        simpa using summable_pow_mul_geometric_of_norm_lt_one 1 hρ
      have h2 : Summable fun n : ℕ => ρ ^ n := summable_geometric_of_norm_lt_one hρ
      have := (h1.mul_left 64).add (h2.mul_left 192)
      refine this.congr fun n => ?_
      ring
  have hsub : ∀ t ∈ Set.uIoc ε 1, t ∈ Set.Icc ε 1 := by
    intro t ht; rw [Set.uIoc_of_le hε1] at ht; exact ⟨ht.1.le, ht.2⟩
  have hmeas : ∀ n, Measurable (f1S n) := fun n => by unfold f1S; fun_prop
  refine intervalIntegral.hasSum_integral_of_dominated_convergence
    (fun n _ => 32 * (2 * (n : ℝ) + 6) * (((1 - ε) / (1 + ε)) ^ 2) ^ n)
    (fun n => (hmeas n).aestronglyMeasurable)
    (fun n => Filter.Eventually.of_forall fun t ht => f1S_bound hε (hsub t ht) n)
    (Filter.Eventually.of_forall fun t _ => bound_summable hε)
    intervalIntegral.intervalIntegrable_const
    (Filter.Eventually.of_forall fun t ht =>
      (Summable.of_norm_bounded (bound_summable hε) (fun n => f1S_bound hε (hsub t ht) n)).hasSum)

end QOU.Observations.BetheLogSeries
