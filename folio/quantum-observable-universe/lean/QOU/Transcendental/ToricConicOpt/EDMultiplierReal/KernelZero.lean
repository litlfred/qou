import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.KernelNonneg

/-!
# `EDMultiplierReal`, step 6 of 18: `kernel_zero`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T1 kernel_zero
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

theorem kernel_zero (n : ℕ) : kernel n 0 = n + 1 := by
  simp [kernel, overlap_zero]

end QOU.Optimization.EDMultiplier
