import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.KernelZero

/-!
# `EDMultiplierReal`, step 7 of 18: `kernel_antitoneOn`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T1 kernel_antitoneOn
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

theorem kernel_antitoneOn (n : ℕ) : AntitoneOn (kernel n) (Set.Icc 0 π) :=
  fun _ ha _ hb hab =>
    mul_le_mul_of_nonneg_left (overlap_antitoneOn n ha hb hab) (by positivity)

end QOU.Optimization.EDMultiplier
