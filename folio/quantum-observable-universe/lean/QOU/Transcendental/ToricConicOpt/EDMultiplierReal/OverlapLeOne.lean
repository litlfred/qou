import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.OverlapNonneg

/-!
# `EDMultiplierReal`, step 2 of 18: `overlap_le_one`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T3 overlap_le_one
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

theorem overlap_le_one (n : ℕ) (γ : ℝ) : overlap n γ ≤ 1 := by
  unfold overlap; rw [pow_mul]
  exact pow_le_one₀ (sq_nonneg _) (Real.cos_sq_le_one _)

end QOU.Optimization.EDMultiplier
