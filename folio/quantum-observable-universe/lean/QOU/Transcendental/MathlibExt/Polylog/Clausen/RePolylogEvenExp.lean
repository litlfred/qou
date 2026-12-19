import QOU.Transcendental.MathlibExt.Polylog.Clausen.ImCexpDivPow

/-!
# `Clausen`, step 9 of 15: `re_polylog_even_exp`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T2 re_polylog_even_exp
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- **`Re Li_{2k}(e^{iθ})` in closed form.** For `k ≥ 1` and `0 ≤ θ ≤ 2π`, the real
part of `Σ_{n≥1} e^{inθ}/n^{2k}` equals `(−1)^{k+1}(2π)^{2k}/(2·(2k)!) · B_{2k}(θ/2π)`. -/
theorem re_polylog_even_exp {k : ℕ} (hk : k ≠ 0) {θ : ℝ} (hθ : θ ∈ Icc 0 (2 * π)) :
    (∑' n : ℕ, Complex.exp (((n : ℝ) * θ : ℝ) * Complex.I) / (n : ℂ) ^ (2 * k)).re
      = (-1 : ℝ) ^ (k + 1) * (2 * π) ^ (2 * k) / 2 / (2 * k)! *
          bernoulliFun (2 * k) (θ / (2 * π)) := by
  rw [Complex.re_tsum (summable_cexp_div_pow (by omega) θ)]
  simp only [re_cexp_div_pow]
  exact (hasSum_cos_div_pow_even hk hθ).tsum_eq

end Polylog.Clausen
