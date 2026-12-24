import QOU.Transcendental.MathlibExt.EDCoherentLocalityReal
import QOU.Transcendental.MathlibExt.EDCoherentLocalityReal.OverlapLeInv
import ToricConicOpt.EDMultiplier
import QOU.Transcendental.ToricConicOpt.LagrangianCollisionFlowReal
import QOU.Transcendental.ToricConicOpt.LagrangianCollisionFlowReal.SelectedLocallyConstant
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.FieldSimp

/-!
# `EDMultiplierReal`, step 1 of 18: `overlap_nonneg`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T3 overlap_nonneg
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.Optimization.EDMultiplier

open Real Filter Topology
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

/-! ### The overlap and the kernel on the divisor -/

theorem overlap_nonneg (n : ℕ) (γ : ℝ) : 0 ≤ overlap n γ := by
  unfold overlap; rw [pow_mul]; positivity

end QOU.Optimization.EDMultiplier
