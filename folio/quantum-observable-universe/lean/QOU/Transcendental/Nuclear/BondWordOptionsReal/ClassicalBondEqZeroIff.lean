import QOU.Transcendental.Nuclear.BondWordOptionsReal.LogDropTz
import QOU.Transcendental.Nuclear.BondWordOptionsReal
import QOU.Nuclear.BondWordOptions
import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount

/-!
# `BondWordOptionsReal`, step 4 of 7: `classicalBond_eq_zero_iff`

Split from `QOU.Transcendental.Nuclear.BondWordOptionsReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 classicalBond_eq_zero_iff
-/


namespace QOU.Nuclear.BondWordOptions

open Equiv Equiv.Perm _root_.OrbitCount QOU.MassTheory.ClassicalLogBindingCycleCount


section ClassicalLogOptionA

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- **Option A, structural core (⇐ and ⇒).** -/
theorem classicalBond_eq_zero_iff {E₀ : ℝ} (hE : E₀ ≠ 0) (π : Perm α) :
    classicalLogBinding E₀ 1 π = 0 ↔ π = 1 := by
  rw [classicalLogBinding_of_trivial_free, ← orbitDefect_eq_zero_iff]
  have hl : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h | h
    · exact absurd h (mul_ne_zero hE hl)
    · exact_mod_cast h
  · intro h; rw [h]; simp


end ClassicalLogOptionA
end QOU.Nuclear.BondWordOptions
