import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `q ^ (n choose 2)` beats `(2n)! / c ^ n` for `q > 1`

Archimedean step: T2 tendsto_pow_choose_div_factorial
-/

namespace BraidKnotOctonion.QGaussian

open Filter

theorem tendsto_pow_choose_div_factorial {q c : ℝ} (hq : 1 < q) (hc : 0 < c) :
    Tendsto (fun n : ℕ => q ^ n.choose 2 * c ^ n / (n + n).factorial) atTop atTop := by
  have hq0 : 0 < q := by linarith
  -- the ratio of consecutive terms
  have hratio : ∀ᶠ n : ℕ in atTop, 2 * ((n + n + 1) * (n + n + 2) : ℝ) ≤ q ^ n * c := by
    have h1 := (tendsto_pow_const_div_const_pow_of_one_lt 2 hq)
    have h2 : ∀ᶠ n : ℕ in atTop, (n : ℝ) ^ 2 / q ^ n < c / 24 :=
      h1.eventually_lt_const (by positivity)
    filter_upwards [h2, eventually_ge_atTop 1] with n hn hn1
    rw [div_lt_iff₀ (by positivity)] at hn
    have h3 : (1 : ℝ) ≤ n := by exact_mod_cast hn1
    nlinarith
  obtain ⟨n₀, hn₀⟩ := eventually_atTop.1 hratio
  rw [← tendsto_add_atTop_iff_nat n₀]
  refine tendsto_atTop_of_geom_le (c := 2) (by positivity) one_lt_two fun n => ?_
  have h := hn₀ (n + n₀) (by omega)
  obtain ⟨m, hm⟩ : ∃ m, m = n + n₀ := ⟨_, rfl⟩
  have e : n + 1 + n₀ = m + 1 := by omega
  rw [← hm] at h
  rw [e, ← hm]
  have hf : ((m + 1 + (m + 1)).factorial : ℝ) = (m + m + 1) * (m + m + 2) * (m + m).factorial := by
    have : m + 1 + (m + 1) = m + m + 1 + 1 := by ring
    rw [this, Nat.factorial_succ, Nat.factorial_succ]; push_cast; ring
  have hch : (m + 1).choose 2 = m + m.choose 2 := by
    rw [Nat.choose_succ_succ' m 1, Nat.choose_one_right]
  have hfp : (0 : ℝ) < (m + m).factorial := by exact_mod_cast Nat.factorial_pos _
  rw [hf, hch, pow_add, pow_succ, ← mul_div_assoc, div_le_div_iff₀ hfp (by positivity)]
  have hpos : 0 ≤ q ^ m.choose 2 * c ^ m * (m + m).factorial := by positivity
  nlinarith [mul_le_mul_of_nonneg_left h hpos]

end BraidKnotOctonion.QGaussian
