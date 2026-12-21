import QOU.Transcendental.BraidsAndKnots.BringFiberActionInstance

/-!
# `BringFiberActionInstance`, step 1 of 2: `s5_so3_fiber_action_unconditional`

Split from `QOU.Transcendental.BraidsAndKnots.BringFiberActionInstance` so that each module carries one archimedean step.
The file's overview is in `BringFiberActionInstance.lean`. Statement and proof unchanged.

Archimedean step: T3 s5_so3_fiber_action_unconditional
-/

namespace QOU.BraidsAndKnots
open Real

/-- **`s5_so3_fiber_action_scaffold` is now unconditional** (the `BringFiberAction` hypothesis is
discharged by the icosahedral Reeb map): the partition `dim²` sum is `120`, conjugation is involutive,
and conjugate partitions share a fibre rotation. -/
theorem s5_so3_fiber_action_unconditional :
    (PartitionOf5.allList.map (fun p => p.dim ^ 2)).sum = 120 ∧
    (∀ p : PartitionOf5, p.conjugate.conjugate = p) ∧
    (∀ p : PartitionOf5,
      bringFiberAction_icosahedral.irrepToRotation p.conjugate.toA5Irrep
        = bringFiberAction_icosahedral.irrepToRotation p.toA5Irrep) :=
  s5_so3_fiber_action_scaffold

end QOU.BraidsAndKnots
