import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HornTermZero

/-!
# `ClausenHorn`, step 8 of 19: `hasDerivAt_hornTerm`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T3 hasDerivAt_hornTerm
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- `d/dy hornTerm m y = hornDeriv m y`. -/
lemma hasDerivAt_hornTerm (m : ℕ) (y : ℝ) : HasDerivAt (hornTerm m) (hornDeriv m y) y := by
  have h := (hasDerivAt_pow (2 * m + 3) y).const_mul
    (zetaR (2 * (m + 1)) / ((m + 1) * (2 * m + 3) * (2 * π) ^ (2 * (m + 1))))
  convert h using 1
  · funext z
    simp only [hornTerm]
    ring
  · simp only [hornDeriv, show 2 * m + 3 - 1 = 2 * (m + 1) by omega]
    rw [div_pow, ← pow_mul, ← pow_mul]
    push_cast
    field_simp

end Polylog.ClausenHorn
