import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.KernelAntitoneOn

/-!
# `EDMultiplierReal`, step 8 of 18: `kernel_le`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T3 kernel_le
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

theorem kernel_le (n : ℕ) {γ : ℝ} (hγ : |γ| ≤ π) :
    kernel n γ ≤ ((n : ℝ) + 1) * (1 / (1 + γ ^ 2 / 4)) ^ n :=
  mul_le_mul_of_nonneg_left (overlap_le n hγ) (by positivity)

end QOU.Optimization.EDMultiplier
