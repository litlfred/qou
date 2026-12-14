import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HasSumClausenTwoHorn

/-!
# `ClausenHorn`, step 18 of 19: `hornN_nonneg`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T3 hornN_nonneg
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-! ### Two-sided truncation bounds -/

/-- For `θ > 0` every horn term `ζ(2n) θ^{2n+1}/(n(2n+1)(2π)^{2n})` is `≥ 0`. -/
lemma hornN_nonneg {θ : ℝ} (h0 : 0 < θ) (n : ℕ) :
    0 ≤ zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)) :=
  div_nonneg (mul_nonneg (zetaR_nonneg _) (pow_nonneg h0.le _)) (by positivity)

end Polylog.ClausenHorn
