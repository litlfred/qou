import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Core.LadderFactorBound

/-!
# LadderFactorBound: the archimedean step

The algebraic part of this module lives in `QOU.Core.LadderFactorBound` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `ladderN2_le` (kept with it, because their statements or proofs are analytic or use it: `ladderN2_lt_of_one_le`, `ladder_lt_of_one_le`, `ladder_lt_of_rungs`, `ladder_deficit_ge_of_rungs`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 ladderN2_le

Archimedean step: T3 `ladderN2_le`. The remaining 4 statement(s) of this file are one per module in the `LadderFactorBound/` chain; import `QOU.Transcendental.Nuclear.LadderFactorBound.LadderDeficitGeOfRungs` for all of them.

-/
set_option autoImplicit false

namespace QOU.QBeta.LadderFactorBound

theorem ladderN2_le (u a : ℝ) (hu2 : u ^ 2 ≤ 1) :
    Real.cos (a - u / 2) * (1 - u ^ 2) ≤ 1 - u ^ 2 := by
  nlinarith [Real.cos_le_one (a - u / 2), Real.neg_one_le_cos (a - u / 2)]


end QOU.QBeta.LadderFactorBound
