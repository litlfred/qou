import QOU.Transcendental.MathlibExt.ExponentOfConvergence.SumDivisorLeCount
import QOU.Transcendental.MathlibExt.ExponentOfConvergence

/-!
# `ExponentOfConvergence`, step 4 of 7: `count_le_rpow`

Split from `QOU.Transcendental.MathlibExt.ExponentOfConvergence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 count_le_rpow
-/

open Real Metric Set Function

namespace ExponentOfConvergence

open JensenZeroCounting
open HadamardFactorization (IsEntireOfOrderLE)

/-- **The counting bound.** Under `IsEntireOfOrderLE f ρ` with `0 ≤ ρ` and `f 0 ≠ 0`,
there is `K` with `n(r) ≤ K · r^ρ` for every `r ≥ 1`. -/
theorem count_le_rpow {f : ℂ → ℂ} {ρ : ℝ} (hf : IsEntireOfOrderLE f ρ) (hf0 : f 0 ≠ 0)
    (hρ : 0 ≤ ρ) : ∃ K : ℝ, 0 ≤ K ∧ ∀ r : ℝ, 1 ≤ r → count f r ≤ K * r ^ ρ := by
  obtain ⟨hd, A, C, hC, hgrowth⟩ := hf
  set B := max A 1
  have hB1 : 1 ≤ B := le_max_right _ _
  have hlog2 : 0 < log 2 := log_pos one_lt_two
  set c0 := |log B - log ‖f 0‖|
  refine ⟨(c0 + C * 2 ^ ρ) / log 2, by positivity, fun r hr => ?_⟩
  have hr0 : 0 < r := lt_of_lt_of_le one_pos hr
  set M := B * exp (C * (2 * r) ^ ρ)
  have hM : 1 ≤ M := by
    have : 1 ≤ exp (C * (2 * r) ^ ρ) := one_le_exp (by positivity)
    nlinarith
  have hbound : ∀ z ∈ sphere (0 : ℂ) (2 * r), ‖f z‖ ≤ M := by
    intro z hz
    have hz' : ‖z‖ = 2 * r := by simpa using hz
    calc ‖f z‖ ≤ A * exp (C * ‖z‖ ^ ρ) := hgrowth z
      _ ≤ B * exp (C * ‖z‖ ^ ρ) := mul_le_mul_of_nonneg_right (le_max_left _ _) (exp_pos _).le
      _ = M := by rw [hz']
  have hcount := zero_count_le hd hf0 hr0 hM hbound
  have hlogM : log M = log B + C * (2 * r) ^ ρ := by
    rw [log_mul (by positivity) (exp_pos _).ne', log_exp]
  have hrρ : 1 ≤ r ^ ρ := one_le_rpow hr hρ
  have h2r : (2 * r) ^ ρ = 2 ^ ρ * r ^ ρ := mul_rpow (by norm_num) hr0.le
  have hc0 : log B - log ‖f 0‖ ≤ c0 * r ^ ρ := by
    calc log B - log ‖f 0‖ ≤ c0 := le_abs_self _
      _ = c0 * 1 := (mul_one _).symm
      _ ≤ c0 * r ^ ρ := mul_le_mul_of_nonneg_left hrρ (abs_nonneg _)
  rw [count, div_mul_eq_mul_div, le_div_iff₀ hlog2]
  have h2ρ : 0 < (2 : ℝ) ^ ρ := by positivity
  calc (∑ᶠ u, (MeromorphicOn.divisor f (closedBall 0 r) u : ℝ)) * log 2
      ≤ log M - log ‖f 0‖ := hcount
    _ = (log B - log ‖f 0‖) + C * 2 ^ ρ * r ^ ρ := by rw [hlogM, h2r]; ring
    _ ≤ c0 * r ^ ρ + C * 2 ^ ρ * r ^ ρ := by linarith
    _ = (c0 + C * 2 ^ ρ) * r ^ ρ := by ring

end ExponentOfConvergence
