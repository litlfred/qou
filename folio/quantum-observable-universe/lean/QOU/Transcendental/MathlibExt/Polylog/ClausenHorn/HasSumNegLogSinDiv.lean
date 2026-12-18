import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HasSumNegLogSincCore

/-!
# `ClausenHorn`, step 6 of 19: `hasSum_neg_log_sin_div`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T2 hasSum_neg_log_sin_div
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- **Log-sinc power series** (Lewin (4.23)). For `|x| < π`,
`−log(sin x / x) = Σ_{n≥1} ζ(2n) x^{2n} / (n π^{2n})`
(the `n = 0` term is `0` because of the factor `1/n`; at `x = 0` both sides are `0`). -/
theorem hasSum_neg_log_sin_div {x : ℝ} (hx : |x| < π) :
    HasSum (fun n : ℕ => zetaR (2 * n) * x ^ (2 * n) / (n * π ^ (2 * n)))
      (-Real.log (Real.sin x / x)) := by
  rcases eq_or_ne x 0 with rfl | hx0
  · convert hasSum_zero using 1
    · funext n
      rcases n with _ | n <;> simp
    · simp
  have hu : |x / π| < 1 := by
    rw [abs_div, abs_of_pos pi_pos, div_lt_one pi_pos]; exact hx
  have hu0 : x / π ≠ 0 := div_ne_zero hx0 pi_ne_zero
  have h := hasSum_neg_log_sinc_core hu hu0
  rw [mul_div_cancel₀ _ pi_ne_zero] at h
  refine (hasSum_nat_add_iff' 1).1 ?_
  simp only [Finset.sum_range_one, Nat.cast_zero, zero_mul, div_zero, sub_zero]
  convert h using 1
  funext m
  push_cast
  rw [div_pow, div_pow, ← pow_mul, ← pow_mul]
  field_simp

end Polylog.ClausenHorn
