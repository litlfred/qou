import QOU.Transcendental.Nuclear.LadderUniformBound
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import QOU.Core.LadderUniformBound

/-!
# `LadderUniformBound`, step 2 of 3: `sum_bound_of_ladder_ge`

Split from `QOU.Transcendental.Nuclear.LadderUniformBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_bound_of_ladder_ge
-/

set_option autoImplicit false


namespace QOU.QBeta.LadderUniformBound


/-- The contrapositive an agent actually wants: a ladder that DOES reach `F`
forces a total absolute rung weight above `S`.  Reading the corpus numbers into
it is the probe's job, not this file's. -/
theorem sum_bound_of_ladder_ge (u α F S : ℝ) (l : List ℝ)
    (hu : 0 < u) (hu2 : u ^ 2 < 1) (hS1 : S < 1) (hF : 1 < F * (1 - S))
    (hreach : F ≤ Real.cos (α - u / 2) * (1 - u ^ 2) * (l.map (fun x => 1 + x)).prod) :
    S < (l.map abs).sum := by
  by_contra hcon
  push_neg at hcon
  exact absurd hreach (not_le.mpr (ladder_lt_of_sum_bound u α F S l hu hu2 hcon hS1 hF))


end QOU.QBeta.LadderUniformBound
