import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.KernelLtOneOfFar

/-!
# `EDMultiplierReal`, step 11 of 18: `kernel_gt_one_of_near`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T3 kernel_gt_one_of_near
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

/-- **Explicit inner radius**: `K_n(γ) > 1` once `1 ≤ n` and `(n+1) γ² < 4`. -/
theorem kernel_gt_one_of_near {n : ℕ} (hn : 1 ≤ n) {γ : ℝ}
    (hnear : ((n : ℝ) + 1) * γ ^ 2 < 4) : 1 < kernel n γ := by
  have hg2' : γ ^ 2 < 2 := by
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have hg2 : 0 ≤ γ ^ 2 := sq_nonneg γ
    nlinarith
  have hcos : 1 - γ ^ 2 / 8 ≤ Real.cos (γ / 2) := by
    have := Real.one_sub_sq_div_two_le_cos (x := γ / 2)
    have e : (γ / 2) ^ 2 / 2 = γ ^ 2 / 8 := by ring
    linarith
  have hc2 : 1 - γ ^ 2 / 4 ≤ Real.cos (γ / 2) ^ 2 := by
    have h0 : 0 ≤ 1 - γ ^ 2 / 8 := by linarith
    nlinarith [mul_le_mul hcos hcos h0 (le_trans h0 hcos)]
  have hp : (Real.cos (γ / 2) ^ 2) ^ n ≤ overlap n γ := by
    unfold overlap; rw [pow_mul]
  exact kernel_lower_gt_one_of_near hn (by ring) hnear hc2 hp

end QOU.Optimization.EDMultiplier
