import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Core.BetheLogTailAlgebra

/-!
# Bethe-log 1S tail bound: `tk_exact` (Lemma 1)

For `k = n + 2 ≥ 2` and `a = (k−1)/(k+1)`, the 1S series term `t_k = 2/k − I_k`, with
`I_k = k ∫₀¹ w^{2k−3} (1+w)³ (w² − a)/(w + a) dw`, equals
`3k/((4k² − 1)(k² − 1)) − 2 ∫₀¹ w^{2k−2} (1+w)² (1−w) / ((k−1) + (k+1) w) dw`.
The integrands differ by a polynomial (the exact division `QOU.Core.BetheLogTail.bethe_tail_division`), whose integral is `2/k − 3k/((4k² − 1)(k² − 1))`.

Archimedean step: T3 tk_exact
-/

namespace QOU.Observations.BetheLogTail

open intervalIntegral QOU.Core.BetheLogTail

/-- **Lemma 1.** The exact form of each 1S term, `k = n + 2`. -/
theorem tk_exact (n : ℕ) :
    2 / ((n : ℝ) + 2) - ((n : ℝ) + 2) * ∫ w in (0:ℝ)..1,
        w ^ (2 * n + 1) * (1 + w) ^ 3 * (w ^ 2 - ((n : ℝ) + 1) / ((n : ℝ) + 3))
          / (w + ((n : ℝ) + 1) / ((n : ℝ) + 3))
      = 3 * ((n : ℝ) + 2) / ((4 * ((n : ℝ) + 2) ^ 2 - 1) * (((n : ℝ) + 2) ^ 2 - 1))
        - 2 * ∫ w in (0:ℝ)..1,
            w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) / (((n : ℝ) + 1) + ((n : ℝ) + 3) * w) := by
  have tk_integrand : ∀ {w : ℝ}, 0 ≤ w →
    ((n : ℝ) + 2) * (w ^ (2 * n + 1) * (1 + w) ^ 3 * (w ^ 2 - ((n : ℝ) + 1) / ((n : ℝ) + 3))
          / (w + ((n : ℝ) + 1) / ((n : ℝ) + 3)))
        = 2 * (w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) / (((n : ℝ) + 1) + ((n : ℝ) + 3) * w))
          + (((n : ℝ) + 2) * w ^ (2 * n + 5) + (2 * (n : ℝ) + 6) * w ^ (2 * n + 4)
              + 4 * w ^ (2 * n + 3) + (-2 * (n : ℝ) - 2) * w ^ (2 * n + 2)
              - ((n : ℝ) + 2) * w ^ (2 * n + 1))  := by
    intro w hw
    have hn : (0:ℝ) ≤ n := Nat.cast_nonneg n
    have h3 : (n : ℝ) + 3 ≠ 0 := by positivity
    have hd : ((n : ℝ) + 1) + ((n : ℝ) + 3) * w ≠ 0 := by positivity
    have hd' : w + ((n : ℝ) + 1) / ((n : ℝ) + 3) ≠ 0 := by positivity
    have key : w + ((n : ℝ) + 1) / ((n : ℝ) + 3) = (((n : ℝ) + 1) + ((n : ℝ) + 3) * w) / ((n : ℝ) + 3) := by
      field_simp; ring
    rw [key]
    field_simp
    ring
  have hn : (0:ℝ) ≤ n := Nat.cast_nonneg n
  have hcont1 : ContinuousOn (fun w : ℝ => w ^ (2 * n + 1) * (1 + w) ^ 3 *
      (w ^ 2 - ((n : ℝ) + 1) / ((n : ℝ) + 3)) / (w + ((n : ℝ) + 1) / ((n : ℝ) + 3))) (Set.uIcc 0 1) := by
    apply ContinuousOn.div (by fun_prop) (by fun_prop)
    intro w hw; rw [Set.uIcc_of_le zero_le_one] at hw; have := hw.1; positivity
  have hcont2 : ContinuousOn (fun w : ℝ => w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) /
      (((n : ℝ) + 1) + ((n : ℝ) + 3) * w)) (Set.uIcc 0 1) := by
    apply ContinuousOn.div (by fun_prop) (by fun_prop)
    intro w hw; rw [Set.uIcc_of_le zero_le_one] at hw; have := hw.1; positivity
  rw [← integral_const_mul]
  have heq : ∫ w in (0:ℝ)..1, ((n : ℝ) + 2) * (w ^ (2 * n + 1) * (1 + w) ^ 3 *
        (w ^ 2 - ((n : ℝ) + 1) / ((n : ℝ) + 3)) / (w + ((n : ℝ) + 1) / ((n : ℝ) + 3)))
      = ∫ w in (0:ℝ)..1, (2 * (w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) /
          (((n : ℝ) + 1) + ((n : ℝ) + 3) * w))
        + (((n : ℝ) + 2) * w ^ (2 * n + 5) + (2 * (n : ℝ) + 6) * w ^ (2 * n + 4)
            + 4 * w ^ (2 * n + 3) + (-2 * (n : ℝ) - 2) * w ^ (2 * n + 2)
            - ((n : ℝ) + 2) * w ^ (2 * n + 1))) := by
    apply integral_congr
    intro w hw
    rw [Set.uIcc_of_le zero_le_one] at hw
    exact tk_integrand hw.1
  rw [heq, integral_add ((hcont2.intervalIntegrable).const_mul 2) (by apply Continuous.intervalIntegrable; fun_prop),
    integral_const_mul]
  have hi : ∀ m : ℕ, ∀ c : ℝ, IntervalIntegrable (fun w : ℝ => c * w ^ m) MeasureTheory.volume 0 1 :=
    fun m c => Continuous.intervalIntegrable (by fun_prop) 0 1
  rw [integral_sub ((((hi _ _).add (hi _ _)).add (hi _ _)).add (hi _ _)) (hi _ _),
    integral_add (((hi _ _).add (hi _ _)).add (hi _ _)) (hi _ _),
    integral_add ((hi _ _).add (hi _ _)) (hi _ _), integral_add (hi _ _) (hi _ _)]
  simp only [integral_const_mul, integral_pow]
  generalize (∫ w in (0:ℝ)..1, w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) /
      (((n : ℝ) + 1) + ((n : ℝ) + 3) * w)) = G
  push_cast
  have d1 : (2 * (n : ℝ) + 1 + 1) ≠ 0 := by positivity
  have d2 : (2 * (n : ℝ) + 2 + 1) ≠ 0 := by positivity
  have d3 : (2 * (n : ℝ) + 3 + 1) ≠ 0 := by positivity
  have d4 : (2 * (n : ℝ) + 4 + 1) ≠ 0 := by positivity
  have d5 : (2 * (n : ℝ) + 5 + 1) ≠ 0 := by positivity
  have d6 : ((n : ℝ) + 2) ≠ 0 := by positivity
  have h1 : (4 * ((n : ℝ) + 2) ^ 2 - 1) ≠ 0 := by nlinarith
  have h2 : (((n : ℝ) + 2) ^ 2 - 1) ≠ 0 := by nlinarith
  simp only [one_pow, ne_eq, add_eq_zero, one_ne_zero, and_false, not_false_eq_true, zero_pow, sub_zero]
  have h7 : (15 + (n : ℝ) * 16 + (n : ℝ) ^ 2 * 4) ≠ 0 := by positivity
  field_simp
  ring_nf
  field_simp
  ring

end QOU.Observations.BetheLogTail
