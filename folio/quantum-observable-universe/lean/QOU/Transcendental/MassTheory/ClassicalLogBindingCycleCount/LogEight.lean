import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount.CeilingLtPerNucleon

/-!
# `ClassicalLogBindingCycleCount`, step 5 of 9: `log_eight`

Split from `QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClassicalLogBindingCycleCount.lean`.

Archimedean step: T1 log_eight
-/

namespace QOU.MassTheory.ClassicalLogBindingCycleCount
open _root_.OrbitCount

open Equiv Equiv.Perm _root_.OrbitCount
open _root_.OrbitCount

variable {α : Type*} [Fintype α] [DecidableEq α]
theorem log_eight : Real.log 8 = 3 * Real.log 2 := by
  rw [show (8 : ℝ) = 2 ^ 3 by norm_num, Real.log_pow]
  norm_num

end QOU.MassTheory.ClassicalLogBindingCycleCount
