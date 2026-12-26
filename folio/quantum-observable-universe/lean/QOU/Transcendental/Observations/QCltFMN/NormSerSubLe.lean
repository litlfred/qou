import QOU.Transcendental.Observations.QCltFMN.AbsCcLeSharp
import QOU.Transcendental.Observations.QCltFMN.CcOneNear
import QOU.Transcendental.Observations.QCltFMN.CumulantTwoNear

/-!
# `QCltFMN`, step 8 of 12: `norm_ser_sub_le`

Part of the proof of Féray–Méliot–Nikeghbali, Corollary 30; overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `norm_ser_sub_le`
-/

namespace QOU.Observations.QCltFMN

open MeasureTheory ProbabilityTheory Filter Topology Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltEsseenCharFun

variable {μ : Measure ℝ} {N D A : ℝ}

/-- The cumulant series is its quadratic term and a cubic remainder. -/
theorem norm_ser_sub_le [IsProbabilityMeasure μ] (h : HasMGFNearZero μ)
    (hcent : ∫ x, x ∂μ = 0) (hN : 0 < N) (hD : 0 < D) (hA : 0 < A)
    (hcum : UniformCumulantBound μ N D A) {z : ℂ} (hz : Real.exp 1 * (2 * D * A * ‖z‖) < 1) :
    ‖(ser μ).sum z - (variance id μ / 2 : ℝ) * z ^ 2‖
      ≤ N / (4 * D) * (2 * D * A * ‖z‖) ^ 3 / (1 - Real.exp 1 * (2 * D * A * ‖z‖)) := by
  set x := 2 * D * A * ‖z‖ with hx
  have hx0 : 0 ≤ x := by positivity
  have hg : HasSum (fun m : ℕ => N / (4 * D) * x ^ 3 * (Real.exp 1 * x) ^ m)
      (N / (4 * D) * x ^ 3 / (1 - Real.exp 1 * x)) := by
    rw [div_eq_mul_inv (N / (4 * D) * x ^ 3)]
    exact (hasSum_geometric_of_lt_one (by positivity) hz).mul_left _
  have hb : ∀ m : ℕ, ‖(cc μ (m + 3) : ℂ) * z ^ (m + 3)‖
      ≤ N / (4 * D) * x ^ 3 * (Real.exp 1 * x) ^ m := by
    intro m
    rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs]
    refine (mul_le_mul_of_nonneg_right (abs_cc_le_sharp hN hD hA hcum m)
      (by positivity)).trans (le_of_eq ?_)
    rw [hx]; ring
  have hs3 : Summable fun m : ℕ => (cc μ (m + 3) : ℂ) * z ^ (m + 3) :=
    Summable.of_norm_bounded hg.summable hb
  have hs : Summable fun m : ℕ => (cc μ m : ℂ) * z ^ m := (summable_nat_add_iff 3).1 hs3
  have hc2 : cc μ 2 = variance id μ / 2 := by
    rw [cc, cumulant_two_near h hcent]; norm_num [Nat.factorial]
  rw [ser_sum_eq, ← hs.sum_add_tsum_nat_add 3]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, cc_zero, cc_one_near h hcent, hc2]
  rw [show ((0 : ℂ) + ((0 : ℝ) : ℂ) * z ^ 0 + ((0 : ℝ) : ℂ) * z ^ 1
      + ((variance id μ / 2 : ℝ) : ℂ) * z ^ 2 + ∑' i : ℕ, (cc μ (i + 3) : ℂ) * z ^ (i + 3)
      - ((variance id μ / 2 : ℝ) : ℂ) * z ^ 2) = ∑' i : ℕ, (cc μ (i + 3) : ℂ) * z ^ (i + 3) by
    push_cast; ring]
  exact tsum_of_norm_bounded hg hb

end QOU.Observations.QCltFMN
