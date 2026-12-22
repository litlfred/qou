import QOU.Transcendental.Nuclear.FiveTwoDeformedSaddleBranch
import QOU.Nuclear.FiveTwoDeformedSaddle
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# `FiveTwoDeformedSaddleBranch`, step 2 of 4: `exp_branchTerm_eq_one`

Split from `QOU.Transcendental.Nuclear.FiveTwoDeformedSaddleBranch` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exp_branchTerm_eq_one
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex


/-- **`exp (branchTerm x y) = 1` on the curve.**

The exponential collapses the four logarithms to `y²/[(1−y)(1−xy)(1−y/x)]`,
which the saddle condition makes `1`. No branch is chosen — that is the point,
exactly as in `exp_branch_eq_one` at `x = 1`. -/
theorem exp_branchTerm_eq_one {x y : ℂ} (hx : x ≠ 0) (hy : y ≠ 0)
    (h1 : (1 : ℂ) - y ≠ 0) (h2 : (1 : ℂ) - x * y ≠ 0) (h3 : (1 : ℂ) - y / x ≠ 0)
    (hsad : x * y ^ 2 = (1 - y) * (1 - x * y) * (x - y)) :
    Complex.exp (branchTerm x y) = 1 := by
  have hxy : x - y ≠ 0 := by
    intro h
    rw [sub_eq_zero] at h
    exact h3 (by rw [← h, div_self hx, sub_self])
  rw [exp_branchTerm hx hy h1 h2 h3]
  rw [div_eq_one_iff_eq (by exact mul_ne_zero (mul_ne_zero h1 h2) hxy)]
  linear_combination hsad


end QOU.QBeta.FiveTwoDeformedSaddle
