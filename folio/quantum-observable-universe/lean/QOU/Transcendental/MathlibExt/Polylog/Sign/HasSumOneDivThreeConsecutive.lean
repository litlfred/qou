import QOU.Transcendental.MathlibExt.Polylog.Sign.HasDerivAtPolylogCircle

/-!
# `Sign`, step 13 of 23: `hasSum_one_div_three_consecutive`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 hasSum_one_div_three_consecutive
-/

namespace Polylog
open Complex

/-- `∑_{n≥0} 1/((n+1)(n+2)(n+3)) = 1/4`. -/
theorem hasSum_one_div_three_consecutive :
    HasSum (fun n : ℕ => 1 / (((n : ℝ) + 1) * (n + 2) * (n + 3))) (1 / 4) := by
  have ht : Filter.Tendsto (fun n : ℕ => 1 / (((n : ℝ) + 1) * (n + 2))) Filter.atTop (nhds 0) := by
    refine squeeze_zero (fun n => by positivity) (fun n => ?_)
      tendsto_one_div_add_atTop_nhds_zero_nat
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    exact one_div_le_one_div_of_le (by positivity) (by nlinarith)
  rw [hasSum_iff_tendsto_nat_of_nonneg (fun n => by positivity)]
  have hs : ∀ N : ℕ, ∑ n ∈ Finset.range N, 1 / (((n : ℝ) + 1) * (n + 2) * (n + 3))
      = 1 / 4 - 1 / 2 * (1 / (((N : ℝ) + 1) * (N + 2))) := fun N => by
    induction N with
    | zero => norm_num
    | succ N ih =>
      rw [Finset.sum_range_succ, ih]
      have hn : (0 : ℝ) ≤ N := Nat.cast_nonneg N
      push_cast
      field_simp
      ring
  simp only [hs]
  have h := (tendsto_const_nhds (x := (1 / 4 : ℝ))).sub (ht.const_mul (1 / 2))
  rwa [mul_zero, sub_zero] at h

end Polylog
