/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# QOU.Transcendental.Li2Derivative — the derivative of the dilogarithm series

Archimedean step: T2 hasDerivAt_li2

On the open unit disc, the dilogarithm series `Li₂ z = ∑ zⁿ / n²` has derivative
`-log (1 - z) / z` at `z ≠ 0`. This is the first piece of the envelope step for
the transport sum rule (bean `qou-trns`): differentiating `Li₂` along an arc.

The series is written from `n = 1` as `∑' n, z ^ (n+1) / (n+1)^2`.

No measured value.
-/

namespace QOU.Transcendental.Li2Derivative

open Complex Filter Topology

/-- The dilogarithm series on the unit disc, indexed from `n = 1`. -/
noncomputable def li2Series (w : ℂ) : ℂ := ∑' n : ℕ, w ^ (n + 1) / ((n : ℂ) + 1) ^ 2

/-- `Li₂' z = -log (1 - z) / z` on the punctured unit disc. -/
theorem hasDerivAt_li2 {z : ℂ} (hz : ‖z‖ < 1) (hz0 : z ≠ 0) :
    HasDerivAt li2Series (-Complex.log (1 - z) / z) z := by
  set r : ℝ := (‖z‖ + 1) / 2 with hr
  have hr1 : r < 1 := by rw [hr]; linarith
  have hr0 : 0 ≤ r := by rw [hr]; positivity
  have hzr : ‖z‖ < r := by rw [hr]; linarith
  have hsum : Summable (fun n : ℕ => r ^ n) := summable_geometric_of_lt_one hr0 hr1
  have hder : HasDerivAt (fun w : ℂ => ∑' n : ℕ, w ^ (n + 1) / ((n : ℂ) + 1) ^ 2)
      (∑' n : ℕ, z ^ n / ((n : ℂ) + 1)) z := by
    refine hasDerivAt_tsum_of_isPreconnected (u := fun n : ℕ => r ^ n)
      (g := fun (n : ℕ) (w : ℂ) => w ^ (n + 1) / ((n : ℂ) + 1) ^ 2)
      (g' := fun (n : ℕ) (w : ℂ) => w ^ n / ((n : ℂ) + 1))
      (t := Metric.ball (0 : ℂ) r) (y₀ := 0) (y := z) hsum Metric.isOpen_ball
      (convex_ball _ _).isPreconnected ?_ ?_ (Metric.mem_ball_self (by linarith [hzr, norm_nonneg z]))
      ?_ (by simpa [Metric.mem_ball] using hzr)
    · intro n w _
      have h := (hasDerivAt_pow (n + 1) w).div_const (((n : ℂ) + 1) ^ 2)
      convert h using 1
      have hn : ((n : ℂ) + 1) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
      simp only [Nat.add_sub_cancel]
      push_cast
      field_simp
    · intro n w hw
      rw [Metric.mem_ball, dist_zero_right] at hw
      rw [norm_div, norm_pow]
      have hn : (1 : ℝ) ≤ ‖((n : ℂ) + 1)‖ := by
        have : ((n : ℂ) + 1) = ((n + 1 : ℕ) : ℂ) := by push_cast; ring
        rw [this, Complex.norm_natCast]; exact_mod_cast Nat.succ_pos n
      calc ‖w‖ ^ n / ‖((n : ℂ) + 1)‖ ≤ ‖w‖ ^ n / 1 := by
            apply div_le_div_of_nonneg_left (by positivity) (by norm_num) hn
        _ ≤ r ^ n := by rw [div_one]; exact pow_le_pow_left₀ (norm_nonneg _) hw.le n
    · simpa using (summable_zero : Summable fun _ : ℕ => (0 : ℂ))
  have hlog : (∑' n : ℕ, z ^ n / ((n : ℂ) + 1)) = -Complex.log (1 - z) / z := by
    have h := Complex.hasSum_taylorSeries_neg_log hz
    have h2 := (hasSum_nat_add_iff' 1).mpr h
    simp only [Finset.range_one, Finset.sum_singleton, pow_zero, Nat.cast_zero, div_zero,
      sub_zero] at h2
    rw [eq_div_iff hz0]
    have h4 : HasSum (fun n : ℕ => z ^ n / ((n : ℂ) + 1) * z) (-Complex.log (1 - z)) := by
      convert h2 using 1
      funext n
      push_cast
      field_simp
      ring
    rw [← tsum_mul_right]
    exact h4.tsum_eq
  rw [hlog] at hder
  exact hder

end QOU.Transcendental.Li2Derivative
