import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.EdMultiplierZero

/-!
# `EDMultiplierReal`, step 13 of 18: `peakMultiplier_zero`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T1 peakMultiplier_zero
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow
variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

theorem peakMultiplier_zero (μs : Fin m → ℝ) (n : ℕ) : peakMultiplier μs n 0 = μs := by
  simp [peakMultiplier, overlap_zero]

end QOU.Optimization.EDMultiplier
