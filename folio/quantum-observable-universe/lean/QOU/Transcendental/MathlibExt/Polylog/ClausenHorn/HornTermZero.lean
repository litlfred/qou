import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HasSumNegLogSinDiv

/-!
# `ClausenHorn`, step 7 of 19: `hornTerm_zero`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T1 hornTerm_zero
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-! ### The horn series -/

/-- The `m`-th horn term `ζ(2(m+1)) y^{2m+3} / ((m+1)(2m+3)(2π)^{2(m+1)})`. -/
noncomputable def hornTerm (m : ℕ) (y : ℝ) : ℝ :=
  zetaR (2 * (m + 1)) * y ^ (2 * m + 3) / ((m + 1) * (2 * m + 3) * (2 * π) ^ (2 * (m + 1)))

/-- Its derivative `ζ(2(m+1))/(m+1) · (y²/(2π)²)^{m+1}`. -/
noncomputable def hornDeriv (m : ℕ) (y : ℝ) : ℝ :=
  zetaR (2 * (m + 1)) / (m + 1) * (y ^ 2 / (2 * π) ^ 2) ^ (m + 1)

/-- Every horn term vanishes at `y = 0`. -/
lemma hornTerm_zero (m : ℕ) : hornTerm m 0 = 0 := by
  simp [hornTerm]

end Polylog.ClausenHorn
