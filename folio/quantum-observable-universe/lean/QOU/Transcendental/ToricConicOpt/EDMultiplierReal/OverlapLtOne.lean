import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.OverlapAntitoneOn

/-!
# `EDMultiplierReal`, step 4 of 18: `overlap_lt_one`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T3 overlap_lt_one
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

/-- Strictly below `1` away from coincidence. -/
theorem overlap_lt_one {n : ℕ} (hn : 1 ≤ n) {γ : ℝ} (h0 : 0 < γ) (hπ : γ ≤ π) :
    overlap n γ < 1 := by
  unfold overlap; rw [pow_mul]
  have hs : 0 < Real.sin (γ / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith [Real.pi_pos])
  have hc : Real.cos (γ / 2) ^ 2 < 1 := by
    nlinarith [Real.sin_sq_add_cos_sq (γ / 2)]
  exact pow_lt_one₀ (sq_nonneg _) hc (by omega)

end QOU.Optimization.EDMultiplier
