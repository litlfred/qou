import QOU.Transcendental.Nuclear.FiveTwoDeformedSaddleBranch.ExpBranchTermEqOne
import QOU.Nuclear.FiveTwoDeformedSaddle
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# `FiveTwoDeformedSaddleBranch`, step 3 of 4: `branch_data_of_curve`

Split from `QOU.Transcendental.Nuclear.FiveTwoDeformedSaddleBranch` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 branch_data_of_curve
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex


/-- **The branch data of the deformed curve, derived.**

Every point of GGM's deformed 5₂ curve satisfies
`2 log(−y) − log(1−y) − log(1−xy) − log(1−y/x) = k·(2πi)` for some integer `k`.

This is `branch_data_of_cubic` carried along the whole deformation. It comes
from the curve alone: no dilogarithm, no analytic input. -/
theorem branch_data_of_curve {x y : ℂ} (hx : x ≠ 0) (hy : y ≠ 0)
    (h1 : (1 : ℂ) - y ≠ 0) (h2 : (1 : ℂ) - x * y ≠ 0) (h3 : (1 : ℂ) - y / x ≠ 0)
    (hcur : curve x y = 0) :
    ∃ k : ℤ, branchTerm x y = k * (2 * (Real.pi : ℂ) * I) := by
  have hsad := (deformed_saddle_iff_curve x y).mpr hcur
  have hexp := exp_branchTerm_eq_one hx hy h1 h2 h3 hsad
  rwa [Complex.exp_eq_one_iff] at hexp


end QOU.QBeta.FiveTwoDeformedSaddle
