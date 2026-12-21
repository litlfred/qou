import QOU.Transcendental.Nuclear.LadderFactorBound
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Core.LadderFactorBound

/-!
# `LadderFactorBound`, step 2 of 5: `ladderN2_lt_of_one_le`

Split from `QOU.Transcendental.Nuclear.LadderFactorBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ladderN2_lt_of_one_le
-/

set_option autoImplicit false


namespace QOU.QBeta.LadderFactorBound


theorem ladderN2_lt_of_one_le (u a F : ℝ) (hu : 0 < u) (hu2 : u ^ 2 < 1)
    (hF : 1 ≤ F) : Real.cos (a - u / 2) * (1 - u ^ 2) < F := by
  have h := ladderN2_le u a (le_of_lt hu2)
  nlinarith [pow_pos hu 2]


end QOU.QBeta.LadderFactorBound
