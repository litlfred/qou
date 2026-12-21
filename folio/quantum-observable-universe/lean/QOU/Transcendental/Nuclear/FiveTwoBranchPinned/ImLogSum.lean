import QOU.Transcendental.Nuclear.FiveTwoBranchPinned.EqLogOfBranchIntEqZero
import QOU.Transcendental.Nuclear.FiveTwoRootStructure

/-!
# `FiveTwoBranchPinned`, step 3 of 4: `im_logSum`

Split from `QOU.Transcendental.Nuclear.FiveTwoBranchPinned` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 im_logSum
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex


/-- The imaginary part of a three-term log-sum is the sum of the arguments. -/
theorem im_logSum (w₁ w₂ w₃ : ℂ) :
    (Complex.log w₁ + Complex.log w₂ + Complex.log w₃).im = w₁.arg + w₂.arg + w₃.arg := by
  simp [Complex.add_im, Complex.log_im]


end QOU.QBeta.FiveTwoDeformedSaddle
