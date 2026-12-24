import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.Basic

/-!
# `QExponentialAsymptotics`, step 3 of 5: `summable_pow_div`

The double series `Σ_{a, n} z_a^n/n` converges absolutely when `‖z_a‖ ≤ ρ^{2a+1}` with `ρ < 1`: its
terms are at most `ρ^{2a} ρⁿ`.

Archimedean step: T3 summable_pow_div
-/

namespace QOU.QCalculus.QExponentialAsymptotics

/-- `Σ_{a, n} z_a^n/n` converges absolutely when `‖z_a‖ ≤ ρ^{2a+1}` and `ρ < 1`. The terms with
`n = 0` are `0`. -/
theorem summable_pow_div {ρ : ℝ} (h0 : 0 ≤ ρ) (h1 : ρ < 1) {z : ℕ → ℂ}
    (hz : ∀ a, ‖z a‖ ≤ ρ ^ (2 * a + 1)) :
    Summable fun p : ℕ × ℕ => z p.1 ^ p.2 / (p.2 : ℂ) := by
  have hg : Summable fun p : ℕ × ℕ => (ρ ^ 2) ^ p.1 * ρ ^ p.2 :=
    (summable_geometric_of_lt_one (by positivity) (pow_lt_one₀ h0 h1 two_ne_zero)).mul_of_nonneg
      (summable_geometric_of_lt_one h0 h1) (fun _ => by positivity) fun _ => by positivity
  refine Summable.of_norm_bounded hg fun p => ?_
  obtain ⟨a, n⟩ := p
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp only [Nat.cast_zero, div_zero, norm_zero]
    positivity
  · have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    calc ‖z a ^ n / (n : ℂ)‖ = ‖z a‖ ^ n / n := by simp
      _ ≤ ‖z a‖ ^ n := div_le_self (by positivity) hn1
      _ ≤ (ρ ^ (2 * a + 1)) ^ n := pow_le_pow_left₀ (norm_nonneg _) (hz a) n
      _ = ρ ^ ((2 * a + 1) * n) := (pow_mul _ _ _).symm
      _ ≤ ρ ^ (2 * a + n) := pow_le_pow_of_le_one h0 h1.le (by nlinarith)
      _ = (ρ ^ 2) ^ a * ρ ^ n := by rw [pow_add, pow_mul]

end QOU.QCalculus.QExponentialAsymptotics
