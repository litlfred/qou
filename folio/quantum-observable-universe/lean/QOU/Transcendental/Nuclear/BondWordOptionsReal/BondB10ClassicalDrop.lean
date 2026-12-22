import QOU.Transcendental.Nuclear.BondWordOptionsReal.ClassicalBondGeTwoOfEven
import QOU.Transcendental.Nuclear.BondWordOptionsReal
import QOU.Nuclear.BondWordOptions
import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount

/-!
# `BondWordOptionsReal`, step 7 of 7: `bondB10_classical_drop`

Split from `QOU.Transcendental.Nuclear.BondWordOptionsReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 bondB10_classical_drop
-/


namespace QOU.Nuclear.BondWordOptions

open Equiv Equiv.Perm _root_.OrbitCount QOU.MassTheory.ClassicalLogBindingCycleCount


/-- **Under rule A, `B10` and its reverse have `L₂(1) = 2 log 2`.** -/
theorem bondB10_classical_drop (E₀ : ℝ) :
    classicalLogBinding E₀ 1 (bondB10 * QOU.MassTheory.ClassicalLogBindingCycleCount.freeDeuteron) =
        2 * (E₀ * Real.log 2) ∧
      classicalLogBinding E₀ 1 (bondB10rev * QOU.MassTheory.ClassicalLogBindingCycleCount.freeDeuteron) =
        2 * (E₀ * Real.log 2) := by
  have heq : QOU.MassTheory.ClassicalLogBindingCycleCount.freeDeuteron = freeDeuteron := rfl
  rw [heq]
  simp only [classicalLogBinding_of_trivial_free, bondB10_merges_two]
  constructor <;> (push_cast; ring)


end QOU.Nuclear.BondWordOptions
