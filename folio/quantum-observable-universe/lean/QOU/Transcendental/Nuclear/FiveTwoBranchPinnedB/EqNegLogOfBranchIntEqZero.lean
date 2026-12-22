import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB.ExistsIntImEqAdd
import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB

/-!
# `FiveTwoBranchPinnedB`, step 7 of 8: `eq_neg_log_of_branchInt_eq_zero`

Split from `QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eq_neg_log_of_branchInt_eq_zero
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

theorem eq_neg_log_of_branchInt_eq_zero {A x : ℂ} (h : Complex.exp (A + Complex.log x) = 1)
    (hk : ∀ k : ℤ, A.im = -x.arg + 2 * π * k → k = 0) : A = -Complex.log x := by
  obtain ⟨n, hn, him⟩ := exists_int_im_eq_add h
  rw [hk n him] at hn
  have hz : A + Complex.log x = 0 := by simpa using hn
  linear_combination hz

end QOU.QBeta.FiveTwoDeformedSaddle
