import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HasDerivAtHornTerm

/-!
# `ClausenHorn`, step 9 of 19: `norm_hornDeriv_le`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T3 norm_hornDeriv_le
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- On `(−ρ, ρ)`, `|hornDeriv m y| ≤ ζ(2) (ρ²/(2π)²)^{m+1}`. -/
lemma norm_hornDeriv_le {ρ y : ℝ} (hy : y ∈ Ioo (-ρ) ρ) (m : ℕ) :
    ‖hornDeriv m y‖ ≤ zetaR 2 * (ρ ^ 2 / (2 * π) ^ 2) ^ (m + 1) := by
  have hy2 : y ^ 2 ≤ ρ ^ 2 := by nlinarith [hy.1, hy.2]
  have hnn : 0 ≤ hornDeriv m y := by
    unfold hornDeriv
    exact mul_nonneg (div_nonneg (zetaR_nonneg _) (by positivity)) (by positivity)
  rw [Real.norm_eq_abs, abs_of_nonneg hnn]
  unfold hornDeriv
  have hm1 : (1 : ℝ) ≤ (m : ℝ) + 1 := by linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]
  calc zetaR (2 * (m + 1)) / (m + 1) * (y ^ 2 / (2 * π) ^ 2) ^ (m + 1)
      ≤ zetaR (2 * (m + 1)) * (y ^ 2 / (2 * π) ^ 2) ^ (m + 1) := by
        gcongr
        exact div_le_self (zetaR_nonneg _) hm1
    _ ≤ zetaR 2 * (ρ ^ 2 / (2 * π) ^ 2) ^ (m + 1) := by
        gcongr
        · exact zetaR_nonneg 2
        · exact zetaR_le_of_le (by norm_num) (by omega)

end Polylog.ClausenHorn
