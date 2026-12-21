import QOU.Transcendental.Nuclear.BondWordOptionsReal.ClassicalBondPosIff
import QOU.Transcendental.Nuclear.BondWordOptionsReal
import QOU.Nuclear.BondWordOptions
import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount

/-!
# `BondWordOptionsReal`, step 6 of 7: `classicalBond_ge_two_of_even`

Split from `QOU.Transcendental.Nuclear.BondWordOptionsReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 classicalBond_ge_two_of_even
-/


namespace QOU.Nuclear.BondWordOptions

open Equiv Equiv.Perm _root_.OrbitCount QOU.MassTheory.ClassicalLogBindingCycleCount

section ClassicalLogOptionA

variable {α : Type*} [Fintype α] [DecidableEq α]


/-- **A non-trivial γγ bond merges at least two components.** -/
theorem classicalBond_ge_two_of_even {E₀ : ℝ} (hE : 0 < E₀) (π : Perm α)
    (hsign : sign π = 1) (hne : π ≠ 1) :
    2 * (E₀ * Real.log 2) ≤ classicalLogBinding E₀ 1 π := by
  rw [classicalLogBinding_of_trivial_free]
  obtain ⟨k, hk⟩ := merges_even_of_sign_one π hsign
  have h0 : orbitDefect π ≠ 0 := fun h => hne ((orbitDefect_eq_zero_iff π).mp h)
  have hk1 : 1 ≤ k := by omega
  have : (2 : ℝ) ≤ orbitDefect π := by rw [hk]; push_cast; exact_mod_cast (by omega : 2 ≤ k + k)
  have hl : 0 ≤ E₀ * Real.log 2 := mul_nonneg hE.le (Real.log_nonneg (by norm_num))
  nlinarith

end ClassicalLogOptionA


end QOU.Nuclear.BondWordOptions
