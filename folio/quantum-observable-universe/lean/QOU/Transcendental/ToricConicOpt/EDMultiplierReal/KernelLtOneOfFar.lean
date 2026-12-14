import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.KernelTendstoZero

/-!
# `EDMultiplierReal`, step 10 of 18: `kernel_lt_one_of_far`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T3 kernel_lt_one_of_far
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

/-- **Explicit outer radius**: `K_n(γ) < 1` once `32 < (n − 1) γ⁴`. -/
theorem kernel_lt_one_of_far {n : ℕ} {γ : ℝ} (hγ : |γ| ≤ π)
    (hfar : 32 < ((n : ℝ) - 1) * γ ^ 4) : kernel n γ < 1 :=
  kernel_upper_lt_one_of_far (kernel_le n hγ) hfar

end QOU.Optimization.EDMultiplier
