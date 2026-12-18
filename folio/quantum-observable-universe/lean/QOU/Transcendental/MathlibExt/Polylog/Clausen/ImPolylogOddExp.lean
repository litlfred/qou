import QOU.Transcendental.MathlibExt.Polylog.Clausen.RePolylogEvenExp

/-!
# `Clausen`, step 10 of 15: `im_polylog_odd_exp`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T2 im_polylog_odd_exp
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- **`Im Li_{2k+1}(e^{iθ})` in closed form.** For `k ≥ 1` and `0 ≤ θ ≤ 2π`, the
imaginary part of `Σ_{n≥1} e^{inθ}/n^{2k+1}` equals
`(−1)^{k+1}(2π)^{2k+1}/(2·(2k+1)!) · B_{2k+1}(θ/2π)`. -/
theorem im_polylog_odd_exp {k : ℕ} (hk : k ≠ 0) {θ : ℝ} (hθ : θ ∈ Icc 0 (2 * π)) :
    (∑' n : ℕ, Complex.exp (((n : ℝ) * θ : ℝ) * Complex.I) / (n : ℂ) ^ (2 * k + 1)).im
      = (-1 : ℝ) ^ (k + 1) * (2 * π) ^ (2 * k + 1) / 2 / (2 * k + 1)! *
          bernoulliFun (2 * k + 1) (θ / (2 * π)) := by
  rw [Complex.im_tsum (summable_cexp_div_pow (by omega) θ)]
  simp only [im_cexp_div_pow]
  exact (hasSum_sin_div_pow_odd hk hθ).tsum_eq

end Polylog.Clausen
