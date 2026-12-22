import QOU.Transcendental.Nuclear.BondWordOptionsReal.ClassicalBondEqZeroIff
import QOU.Transcendental.Nuclear.BondWordOptionsReal
import QOU.Nuclear.BondWordOptions
import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount

/-!
# `BondWordOptionsReal`, step 5 of 7: `classicalBond_pos_iff`

Split from `QOU.Transcendental.Nuclear.BondWordOptionsReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 classicalBond_pos_iff
-/


namespace QOU.Nuclear.BondWordOptions

open Equiv Equiv.Perm _root_.OrbitCount QOU.MassTheory.ClassicalLogBindingCycleCount

section ClassicalLogOptionA

variable {α : Type*} [Fintype α] [DecidableEq α]


/-- **Option A, positive form.** -/
theorem classicalBond_pos_iff {E₀ : ℝ} (hE : 0 < E₀) (π : Perm α) :
    0 < classicalLogBinding E₀ 1 π ↔ π ≠ 1 := by
  rw [classicalLogBinding_of_trivial_free]
  have hl : 0 < E₀ * Real.log 2 := mul_pos hE (Real.log_pos (by norm_num))
  constructor
  · intro h h1
    rw [h1, orbitDefect_one] at h; simp at h
  · intro h
    have h0 : orbitDefect π ≠ 0 := fun h0 => h ((orbitDefect_eq_zero_iff π).mp h0)
    have : (0 : ℝ) < orbitDefect π := by exact_mod_cast Nat.pos_of_ne_zero h0
    positivity


end ClassicalLogOptionA
end QOU.Nuclear.BondWordOptions
