import QOU.Transcendental.MathlibExt.Polylog.Clausen.TwoPiMulDiv

/-!
# `Clausen`, step 4 of 15: `hasSum_cos_div_pow_even`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T2 hasSum_cos_div_pow_even
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- **Glaisher–Clausen cosine values.** For `k ≥ 1` and `0 ≤ θ ≤ 2π`,
`Σ_{n≥1} cos(nθ)/n^{2k} = (−1)^{k+1}(2π)^{2k}/(2·(2k)!) · B_{2k}(θ/2π)`,
i.e. `Re Li_{2k}(e^{iθ})` is a Bernoulli polynomial in `θ`. -/
theorem hasSum_cos_div_pow_even {k : ℕ} (hk : k ≠ 0) {θ : ℝ} (hθ : θ ∈ Icc 0 (2 * π)) :
    HasSum (fun n : ℕ => Real.cos (n * θ) / (n : ℝ) ^ (2 * k))
      ((-1 : ℝ) ^ (k + 1) * (2 * π) ^ (2 * k) / 2 / (2 * k)! *
        bernoulliFun (2 * k) (θ / (2 * π))) := by
  have h := hasSum_one_div_nat_pow_mul_cos hk (mem_Icc_div θ hθ)
  simp only [two_pi_mul_div] at h
  convert h using 2 with n
  all_goals first | rfl | ring

end Polylog.Clausen
