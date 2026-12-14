import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.KernelLe

/-!
# `EDMultiplierReal`, step 9 of 18: `kernel_tendsto_zero`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T2 kernel_tendsto_zero
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

/-- **Locality**: for a fixed angle `0 < |γ| ≤ π`, `K_n(γ) → 0` as `n → ∞`. -/
theorem kernel_tendsto_zero {γ : ℝ} (hγ0 : γ ≠ 0) (hγ : |γ| ≤ π) :
    Tendsto (fun n : ℕ => kernel n γ) atTop (𝓝 0) := by
  set r : ℝ := 1 / (1 + γ ^ 2 / 4)
  have hpos : 0 < 1 + γ ^ 2 / 4 := by positivity
  have hr0 : 0 ≤ r := by positivity
  have hr1 : r < 1 := by
    have : 0 < γ ^ 2 := by positivity
    rw [div_lt_one hpos]; linarith
  have hup : Tendsto (fun n : ℕ => ((n : ℝ) + 1) * r ^ n) atTop (𝓝 0) := by
    have h := (tendsto_self_mul_const_pow_of_lt_one hr0 hr1).add
      (tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1)
    rw [add_zero] at h
    refine h.congr (fun n => ?_)
    ring
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hup
    (fun n => kernel_nonneg n γ) (fun n => kernel_le n hγ)

end QOU.Optimization.EDMultiplier
