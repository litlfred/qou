import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.ZetaRNonneg

/-!
# `ClausenHorn`, step 4 of 19: `zetaR_le_of_le`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T3 zetaR_le_of_le
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- `ζ` is non-increasing on the integers `> 1`: if `1 < s ≤ t` then `ζ(t) ≤ ζ(s)`. -/
theorem zetaR_le_of_le {s t : ℕ} (hs : 1 < s) (hst : s ≤ t) : zetaR t ≤ zetaR s := by
  unfold zetaR
  refine Summable.tsum_le_tsum (fun k => ?_) (summable_zetaR (by omega)) (summable_zetaR hs)
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · simp [show t ≠ 0 by omega, show s ≠ 0 by omega]
  · have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
    exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ hk1 hst)

end Polylog.ClausenHorn
