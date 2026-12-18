import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.SummableZetaR

/-!
# `ClausenHorn`, step 2 of 19: `hasSum_zetaR_succ`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T2 hasSum_zetaR_succ
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- For `s > 1`, `Σ_{k≥0} 1/(k+1)^s = ζ(s)`. -/
theorem hasSum_zetaR_succ {s : ℕ} (hs : 1 < s) :
    HasSum (fun k : ℕ => 1 / ((k : ℝ) + 1) ^ s) (zetaR s) := by
  have h := (summable_zetaR hs).hasSum
  rw [← hasSum_nat_add_iff' 1] at h
  have hs0 : s ≠ 0 := by omega
  simpa [Finset.sum_range_one, hs0, zetaR] using h

end Polylog.ClausenHorn
