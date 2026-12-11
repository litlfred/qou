import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount.ClassicalLogBindingLeCeiling

/-!
# `ClassicalLogBindingCycleCount`, step 4 of 9: `ceiling_lt_per_nucleon`

Split from `QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClassicalLogBindingCycleCount.lean`.

Archimedean step: T3 ceiling_lt_per_nucleon
-/

namespace QOU.MassTheory.ClassicalLogBindingCycleCount
open _root_.OrbitCount

open Equiv Equiv.Perm _root_.OrbitCount
open _root_.OrbitCount

variable {α : Type*} [Fintype α] [DecidableEq α]
/-- **3b. Per nucleon, strictly below `E₀ · log 2^k`.** For three strands per nucleon this is
`E₀ · log 8`. -/
theorem ceiling_lt_per_nucleon {E₀ : ℝ} (hE : 0 < E₀) (k A : ℕ) :
    E₀ * Real.log 2 * ((k * A : ℕ) - 1 : ℝ) < A * (E₀ * Real.log ((2 : ℝ) ^ k)) := by
  rw [Real.log_pow]
  have hl : 0 < E₀ * Real.log 2 := mul_pos hE (Real.log_pos (by norm_num))
  push_cast
  nlinarith [hl]

end QOU.MassTheory.ClassicalLogBindingCycleCount
