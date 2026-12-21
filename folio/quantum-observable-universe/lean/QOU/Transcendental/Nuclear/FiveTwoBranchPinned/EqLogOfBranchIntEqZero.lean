import QOU.Transcendental.Nuclear.FiveTwoBranchPinned
import QOU.Transcendental.Nuclear.FiveTwoRootStructure

/-!
# `FiveTwoBranchPinned`, step 2 of 4: `eq_log_of_branchInt_eq_zero`

Split from `QOU.Transcendental.Nuclear.FiveTwoBranchPinned` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eq_log_of_branchInt_eq_zero
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex


/-- **And once the integer is `0`, `A = log x`.**

Taken from the *original* equation rather than by recovering the real part —
that is what keeps this short. -/
theorem eq_log_of_branchInt_eq_zero {A x : ℂ} (h : Complex.exp (A - Complex.log x) = 1)
    (hk : ∀ k : ℤ, A.im = x.arg + 2 * π * k → k = 0) : A = Complex.log x := by
  obtain ⟨n, hn, him⟩ := exists_int_im_eq h
  rw [hk n him] at hn
  simpa using sub_eq_zero.mp (by simpa using hn)


end QOU.QBeta.FiveTwoDeformedSaddle
