import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.HasSumTail
import QOU.Transcendental.Observations.BetheLogSeries.SumIntegralLe
import QOU.Transcendental.Observations.BetheLogSeries.RiemannSumClosed
import QOU.Transcendental.Observations.BetheLogSeries.IntegralPsi

/-!
# 1S Bethe-log series: `hasSum_decomp`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T2 hasSum_decomp
-/

namespace QOU.Observations.BetheLogSeries

open Finset Real intervalIntegral

set_option maxHeartbeats 1000000 in
/-- The termwise decomposition of the 1S series at a cut-off `ε ∈ (0, 1/2]`. -/
theorem hasSum_decomp {ε : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1 / 2) :
    HasSum (fun n : ℕ => 2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y)
      ((-2 * log (1 - exp (-4 * T ε)) - 8 * T ε * (exp (-4 * T ε) / (1 - exp (-4 * T ε))))
        - (∑' n : ℕ, ∫ y in (0:ℝ)..ε, (gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y))
        - ∑' n : ℕ, ∫ y in ε..1, gq (n + 1) y) := by
  have T_pos : ∀ {y : ℝ} (h0 : 0 < y) (h1 : y < 1), 0 < T y := by
      intro y h0 h1
      unfold T
      have := Real.log_lt_log (by linarith) (show 1 - y < 1 + y by linarith)
      linarith

  have gq_succ_succ_eq : ∀ (n : ℕ) {y : ℝ} (h0 : 0 ≤ y) (h1 : y < 1), gq (n + 2) y = f1S n y := by
      intro n y h0 h1
      have a : 0 < 1 + y := by linarith
      have b : 0 < 1 - y := by linarith
      have c : (n : ℝ) + 2 - y ≠ 0 := by have := (Nat.cast_nonneg n : (0:ℝ) ≤ n); linarith
      have d : 1 - y ^ 2 ≠ 0 := by nlinarith
      unfold gq f1S qq
      simp only [div_pow, ← pow_mul]
      push_cast
      field_simp
      ring

  have gq_one_eq : ∀ {y : ℝ} (h0 : 0 ≤ y) (h1 : y < 1), gq 1 y = 16 / (1 + y) ^ 5 := by
      intro y h0 h1
      have a : 0 < 1 + y := by linarith
      have b : 0 < 1 - y := by linarith
      have d : 1 - y ^ 2 ≠ 0 := by nlinarith
      unfold gq qq
      push_cast
      field_simp
      ring

  have ae_ne_one : ∀ᵐ x : ℝ, x ≠ 1 := by
      rw [MeasureTheory.ae_iff]; simp

  have gq_intervalIntegrable_left : ∀ (n : ℕ) {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1 / 2), IntervalIntegrable (gq (n + 1)) MeasureTheory.volume 0 ε := by
      intro n ε h0 h1
      refine ContinuousOn.intervalIntegrable ?_
      intro y hy
      rw [Set.uIcc_of_le h0] at hy
      have h4 : (1 - y ^ 2) ^ 3 * (((n + 1 : ℕ) : ℝ) - y) ≠ 0 := by
        have h3 : 1 - y ^ 2 ≠ 0 := by nlinarith [hy.1, hy.2]
        apply mul_ne_zero (pow_ne_zero _ h3)
        push_cast; linarith [hy.2, (Nat.cast_nonneg n : (0:ℝ) ≤ n)]
      have h1' : 0 < 1 + y := by linarith [hy.1]
      apply ContinuousAt.continuousWithinAt
      unfold gq qq
      fun_prop (disch := first | exact h1'.ne' | exact h4)

  have psi_intervalIntegrable : ∀ (k : ℝ) {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε < 1), IntervalIntegrable (psi k) MeasureTheory.volume 0 ε := by
      intro k ε h0 h1
      refine ContinuousOn.intervalIntegrable ?_
      intro y hy
      rw [Set.uIcc_of_le h0] at hy
      have a : 0 < 1 + y := by linarith [hy.1]
      have b : 0 < 1 - y := by linarith [hy.2]
      have c : 1 - y ^ 2 ≠ 0 := by nlinarith [hy.1, hy.2]
      apply ContinuousAt.continuousWithinAt
      unfold psi T
      fun_prop (disch := first | exact a.ne' | exact b.ne' | exact c)

  have gq_intervalIntegrable_right : ∀ (n : ℕ) {ε : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1), IntervalIntegrable (gq (n + 1)) MeasureTheory.volume ε 1 := by
      intro n ε h0 h1
      have hae : ∀ {g : ℝ → ℝ}, (∀ y, ε ≤ y → y < 1 → gq (n + 1) y = g y) →
          IntervalIntegrable g MeasureTheory.volume ε 1 →
          IntervalIntegrable (gq (n + 1)) MeasureTheory.volume ε 1 := by
        intro g hg hgi
        refine hgi.congr_ae ?_
        rw [Filter.EventuallyEq, MeasureTheory.ae_restrict_iff' measurableSet_uIoc]
        filter_upwards [ae_ne_one] with x hx hxI
        rw [Set.uIoc_of_le h1] at hxI
        exact (hg x hxI.1.le (lt_of_le_of_ne hxI.2 hx)).symm
      rcases n with _ | m
      · refine hae (g := fun y => 16 / (1 + y) ^ 5) (fun y hy0 hy1 => gq_one_eq (by linarith) hy1) ?_
        refine ContinuousOn.intervalIntegrable ?_
        intro y hy
        rw [Set.uIcc_of_le h1] at hy
        have : 0 < 1 + y := by linarith [hy.1]
        apply ContinuousAt.continuousWithinAt
        fun_prop (disch := exact (pow_pos this 5).ne')
      · refine hae (g := f1S m) (fun y hy0 hy1 => gq_succ_succ_eq m (by linarith) hy1) ?_
        refine ContinuousOn.intervalIntegrable ?_
        intro y hy
        rw [Set.uIcc_of_le h1] at hy
        have a : 0 < 1 + y := by linarith [hy.1]
        have c : (m : ℝ) + 2 - y ≠ 0 := by have := (Nat.cast_nonneg m : (0:ℝ) ≤ m); linarith [hy.2]
        apply ContinuousAt.continuousWithinAt
        unfold f1S
        fun_prop (disch := first | exact a.ne' | exact c | exact (pow_pos a 8).ne')

  have error_summable : ∀ {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1 / 2), Summable fun n : ℕ => ∫ y in (0:ℝ)..ε, (gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y) := by
      intro ε h0 h1
      have hnn : ∀ n : ℕ, 0 ≤ ∫ y in (0:ℝ)..ε, |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y| :=
        fun n => integral_nonneg h0 (fun y _ => abs_nonneg _)
      have hs := summable_of_sum_range_le hnn (sum_integral_le h0 h1)
      refine Summable.of_norm_bounded hs (fun n => ?_)
      rw [Real.norm_eq_abs]; exact abs_integral_le_integral_abs h0

  have hasSum_riemann_psi : ∀ {ε : ℝ} (h0 : 0 < ε) (h1 : ε < 1), HasSum (fun n : ℕ => 2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..ε, psi ((n + 1 : ℕ) : ℝ) y)
        (-2 * log (1 - exp (-4 * T ε)) - 8 * T ε * (exp (-4 * T ε) / (1 - exp (-4 * T ε)))) := by
      intro ε h0 h1
      convert riemann_sum_closed (T_pos h0 h1) using 1
      funext n
      rw [integral_psi (by positivity) h0.le h1]
      push_cast
      ring
  have hR := hasSum_riemann_psi h0 (by linarith)
  have hE := (error_summable h0.le h1).hasSum
  have hW := (hasSum_tail h0 (by linarith)).summable.hasSum
  convert (hR.sub hE).sub hW using 1
  funext n
  have hl := gq_intervalIntegrable_left n h0.le h1
  have hr := gq_intervalIntegrable_right n h0 (by linarith)
  rw [← integral_add_adjacent_intervals hl hr,
    integral_sub hl (psi_intervalIntegrable _ h0.le (by linarith))]
  ring

end QOU.Observations.BetheLogSeries
