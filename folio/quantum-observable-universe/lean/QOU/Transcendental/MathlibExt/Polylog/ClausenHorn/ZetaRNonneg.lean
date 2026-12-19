import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.HasSumZetaRSucc

/-!
# `ClausenHorn`, step 3 of 19: `zetaR_nonneg`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T3 zetaR_nonneg
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- `ζ(s) ≥ 0`. -/
theorem zetaR_nonneg (s : ℕ) : 0 ≤ zetaR s :=
  tsum_nonneg fun k => by positivity

end Polylog.ClausenHorn
