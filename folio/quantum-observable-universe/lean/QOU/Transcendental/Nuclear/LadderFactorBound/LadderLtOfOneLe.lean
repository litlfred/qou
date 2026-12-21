import QOU.Transcendental.Nuclear.LadderFactorBound.LadderN2LtOfOneLe
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Core.LadderFactorBound

/-!
# `LadderFactorBound`, step 3 of 5: `ladder_lt_of_one_le`

Split from `QOU.Transcendental.Nuclear.LadderFactorBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ladder_lt_of_one_le
-/

set_option autoImplicit false


namespace QOU.QBeta.LadderFactorBound


theorem ladder_lt_of_one_le (u a F P : ℝ) (hu : 0 < u) (hu2 : u ^ 2 < 1)
    (hP0 : 0 < P) (hP1 : P ≤ 1) (hF : 1 ≤ F) :
    Real.cos (a - u / 2) * (1 - u ^ 2) * P < F := by
  have hu2p : (0:ℝ) < u ^ 2 := pow_pos hu 2
  have hq : (0:ℝ) < 1 - u ^ 2 := by linarith
  have hqP : (0:ℝ) < (1 - u ^ 2) * P := mul_pos hq hP0
  have step1 : Real.cos (a - u / 2) * ((1 - u ^ 2) * P) ≤ 1 * ((1 - u ^ 2) * P) :=
    mul_le_mul_of_nonneg_right (Real.cos_le_one _) (le_of_lt hqP)
  have step2 : (1 - u ^ 2) * P ≤ (1 - u ^ 2) * 1 :=
    mul_le_mul_of_nonneg_left hP1 (le_of_lt hq)
  have : Real.cos (a - u / 2) * (1 - u ^ 2) * P
      = Real.cos (a - u / 2) * ((1 - u ^ 2) * P) := by ring
  rw [this]
  linarith


end QOU.QBeta.LadderFactorBound
