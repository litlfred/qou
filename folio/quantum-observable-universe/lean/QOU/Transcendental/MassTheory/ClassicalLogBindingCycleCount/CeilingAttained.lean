import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount.LogEight

/-!
# `ClassicalLogBindingCycleCount`, step 6 of 9: `ceiling_attained`

Split from `QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClassicalLogBindingCycleCount.lean`.

Archimedean step: T1 ceiling_attained
-/

namespace QOU.MassTheory.ClassicalLogBindingCycleCount
open _root_.OrbitCount

open Equiv Equiv.Perm _root_.OrbitCount
open _root_.OrbitCount

variable {α : Type*} [Fintype α] [DecidableEq α]
/-- **3c. The ceiling is attained exactly by a one-component closure.** -/
theorem ceiling_attained [Nonempty α] (E₀ : ℝ) (σAtom : Perm α)
    (h1 : orbitCount σAtom = 1) :
    classicalLogBinding E₀ 1 σAtom = E₀ * Real.log 2 * ((Fintype.card α : ℝ) - 1) := by
  rw [classicalLogBinding_eq, orbitCount_one, h1]
  push_cast
  ring

/-! ## Subadditivity of the Cayley length, and the sign of a product-assembled `b₃` -/

end QOU.MassTheory.ClassicalLogBindingCycleCount
