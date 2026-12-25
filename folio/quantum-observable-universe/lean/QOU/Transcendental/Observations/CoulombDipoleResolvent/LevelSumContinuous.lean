import QOU.Transcendental.Observations.BetheLogSeries
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Normed.Group.FunctionSeries

/-!
# The Coulomb dipole resolvent: `f1S_tsum_continuousOn`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 f1S_tsum_continuousOn
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- The sum over the levels `k ≥ 2` is continuous on `[ε, 1]`. -/
theorem f1S_tsum_continuousOn {ε : ℝ} (hε : 0 < ε) :
    ContinuousOn (fun y => ∑' n, f1S n y) (Icc ε 1) := by
  set ρ := ((1 - ε) / (1 + ε)) ^ 2 with hρd
  have hρ : ‖ρ‖ < 1 := by
    have habs : |(1 - ε) / (1 + ε)| < 1 := by
      rw [abs_lt, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]; constructor <;> linarith
    rw [Real.norm_eq_abs, abs_pow]; exact pow_lt_one₀ (abs_nonneg _) habs two_ne_zero
  have hsum : Summable fun n : ℕ => 32 * (2 * (n : ℝ) + 6) * ρ ^ n := by
    have h1 : Summable fun n : ℕ => (n : ℝ) * ρ ^ n := by
      simpa using summable_pow_mul_geometric_of_norm_lt_one 1 hρ
    refine ((h1.mul_left 64).add ((summable_geometric_of_norm_lt_one hρ).mul_left 192)).congr
      fun n => ?_
    ring
  refine continuousOn_tsum (fun n => ?_) hsum fun n y hy => ?_
  · intro y hy
    have a : 0 < 1 + y := by linarith [hy.1]
    have c : (n : ℝ) + 2 - y ≠ 0 := by
      have := (Nat.cast_nonneg n : (0:ℝ) ≤ n); linarith [hy.2]
    apply ContinuousAt.continuousWithinAt
    unfold f1S
    fun_prop (disch := first | exact a.ne' | exact c | exact (pow_pos a 8).ne')
  · obtain ⟨h1, h2⟩ := hy
    have y0 : 0 < y := by linarith
    have hn : (0:ℝ) ≤ n := Nat.cast_nonneg n
    have hr0 : 0 ≤ (1 - y) / (1 + y) := div_nonneg (by linarith) (by linarith)
    have hr : (1 - y) / (1 + y) ≤ (1 - ε) / (1 + ε) := by
      rw [div_le_div_iff₀ (by linarith) (by linarith)]; nlinarith
    have hpow : ((1 - y) / (1 + y)) ^ (2 * n) ≤ ρ ^ n := by
      rw [hρd, ← pow_mul]; exact pow_le_pow_left₀ hr0 hr _
    have hfrac0 : 0 ≤ ((n : ℝ) + 2) / (n + 2 - y) := div_nonneg (by linarith) (by linarith)
    have hfrac : ((n : ℝ) + 2) / (n + 2 - y) ≤ 2 := by
      rw [div_le_iff₀ (by linarith)]; nlinarith
    have hs0 : 0 ≤ 1 - y ^ 2 := by nlinarith
    have hs1 : 1 - y ^ 2 ≤ 1 := by nlinarith
    have hP : |y ^ 2 - 2 * ((n : ℝ) + 2) * y + 1| ≤ 2 * (n : ℝ) + 6 := by
      rw [abs_le]; constructor <;> nlinarith
    have hden : 1 ≤ (1 + y) ^ 8 := one_le_pow₀ (by linarith)
    have hρ0 : 0 ≤ ρ ^ n := by positivity
    rw [Real.norm_eq_abs, f1S, abs_div, abs_of_pos (by positivity : (0:ℝ) < (1 + y) ^ 8)]
    refine (div_le_self (abs_nonneg _) hden).trans ?_
    rw [abs_mul, abs_mul, abs_mul, abs_mul, abs_of_nonneg hfrac0, abs_of_nonneg hs0,
      abs_of_nonneg (pow_nonneg hr0 _), abs_of_pos (by norm_num : (0:ℝ) < 16)]
    calc 16 * (((n:ℝ) + 2) / (n + 2 - y)) * (1 - y ^ 2) * ((1 - y) / (1 + y)) ^ (2 * n)
          * |y ^ 2 - 2 * (n + 2) * y + 1|
        ≤ 16 * 2 * 1 * ρ ^ n * (2 * n + 6) := by gcongr
      _ = 32 * (2 * n + 6) * ρ ^ n := by ring

end QOU.Observations.CoulombDipoleResolvent
