import QOU.Transcendental.MathlibExt.Polylog.Clausen.HasSumCosDivPowEven

/-!
# `Clausen`, step 5 of 15: `hasSum_sin_div_pow_odd`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T2 hasSum_sin_div_pow_odd
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- **Glaisher–Clausen sine values.** For `k ≥ 1` and `0 ≤ θ ≤ 2π`,
`Σ_{n≥1} sin(nθ)/n^{2k+1} = (−1)^{k+1}(2π)^{2k+1}/(2·(2k+1)!) · B_{2k+1}(θ/2π)`,
i.e. `Im Li_{2k+1}(e^{iθ})` is a Bernoulli polynomial in `θ`. -/
theorem hasSum_sin_div_pow_odd {k : ℕ} (hk : k ≠ 0) {θ : ℝ} (hθ : θ ∈ Icc 0 (2 * π)) :
    HasSum (fun n : ℕ => Real.sin (n * θ) / (n : ℝ) ^ (2 * k + 1))
      ((-1 : ℝ) ^ (k + 1) * (2 * π) ^ (2 * k + 1) / 2 / (2 * k + 1)! *
        bernoulliFun (2 * k + 1) (θ / (2 * π))) := by
  have h := hasSum_one_div_nat_pow_mul_sin hk (mem_Icc_div θ hθ)
  simp only [two_pi_mul_div] at h
  convert h using 2 with n
  all_goals first | rfl | ring

end Polylog.Clausen
