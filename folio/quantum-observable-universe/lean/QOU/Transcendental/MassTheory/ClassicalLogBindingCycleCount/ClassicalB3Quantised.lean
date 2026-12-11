import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount.CeilingAttained

/-!
# `ClassicalLogBindingCycleCount`, step 7 of 9: `classicalB3_quantised`

Split from `QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClassicalLogBindingCycleCount.lean`.

Archimedean step: T1 classicalB3_quantised
-/

namespace QOU.MassTheory.ClassicalLogBindingCycleCount
open _root_.OrbitCount

open Equiv Equiv.Perm _root_.OrbitCount
open _root_.OrbitCount

variable {α : Type*} [Fintype α] [DecidableEq α]
/-- The classical connected three-body term: the atom's classical binding minus the three
pair bonds', each on the same strands with a classically trivial free word. -/
noncomputable def classicalB3 (E₀ : ℝ) (π₁₂₃ π₁₂ π₁₃ π₂₃ : Perm α) : ℝ :=
  classicalLogBinding E₀ 1 π₁₂₃ - classicalLogBinding E₀ 1 π₁₂
    - classicalLogBinding E₀ 1 π₁₃ - classicalLogBinding E₀ 1 π₂₃

/-- **5. Quantisation.** For any four words, the classical `b₃` is `E₀ log 2` times an integer,
the defect combination below. -/
theorem classicalB3_quantised (E₀ : ℝ) (π₁₂₃ π₁₂ π₁₃ π₂₃ : Perm α) :
    classicalB3 E₀ π₁₂₃ π₁₂ π₁₃ π₂₃
      = E₀ * Real.log 2 * (((orbitDefect π₁₂₃ : ℤ) - orbitDefect π₁₂ - orbitDefect π₁₃
          - orbitDefect π₂₃ : ℤ) : ℝ) := by
  unfold classicalB3
  simp only [classicalLogBinding_of_trivial_free]
  push_cast
  ring

end QOU.MassTheory.ClassicalLogBindingCycleCount
