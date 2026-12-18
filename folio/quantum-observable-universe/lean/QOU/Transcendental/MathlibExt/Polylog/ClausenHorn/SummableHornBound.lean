import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.NormHornDerivLe

/-!
# `ClausenHorn`, step 10 of 19: `summable_hornBound`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T2 summable_hornBound
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- For `0 < ρ < 2π` the geometric majorant `ζ(2) (ρ²/(2π)²)^{m+1}` is summable. -/
lemma summable_hornBound {ρ : ℝ} (hρ0 : 0 < ρ) (hρ : ρ < 2 * π) :
    Summable (fun m : ℕ => zetaR 2 * (ρ ^ 2 / (2 * π) ^ 2) ^ (m + 1)) := by
  have hq0 : 0 ≤ ρ ^ 2 / (2 * π) ^ 2 := by positivity
  have hq1 : ρ ^ 2 / (2 * π) ^ 2 < 1 := by
    rw [div_lt_one (by positivity)]
    exact pow_lt_pow_left₀ hρ hρ0.le (by norm_num)
  exact ((summable_geometric_of_lt_one hq0 hq1).mul_left
    (zetaR 2 * (ρ ^ 2 / (2 * π) ^ 2))).congr (fun m => by ring)

end Polylog.ClausenHorn
