import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount.ClassicalLogBindingEq

/-!
# `ClassicalLogBindingCycleCount`, step 2 of 9: `classicalLogBinding_of_trivial_free`

Split from `QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClassicalLogBindingCycleCount.lean`.

Archimedean step: T1 classicalLogBinding_of_trivial_free
-/

namespace QOU.MassTheory.ClassicalLogBindingCycleCount
open _root_.OrbitCount

open Equiv Equiv.Perm _root_.OrbitCount
open _root_.OrbitCount

variable {α : Type*} [Fintype α] [DecidableEq α]
/-- **2. Classically trivial free word.** With `σ_free = 1` the classical log binding is
`E₀ · log 2` times the Cayley length of the atom permutation. -/
theorem classicalLogBinding_of_trivial_free (E₀ : ℝ) (σAtom : Perm α) :
    classicalLogBinding E₀ 1 σAtom = E₀ * Real.log 2 * (orbitDefect σAtom : ℝ) := by
  rw [classicalLogBinding_eq, orbitCount_one, orbitCount_cast]
  ring

/-! ## The ceiling -/

end QOU.MassTheory.ClassicalLogBindingCycleCount
