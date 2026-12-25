import QOU.Transcendental.BraidsAndKnots.QBetaReebSinhParityReal.ReebCoshBarEvenReal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.BraidsAndKnots.QBetaReebSinhParity

/-!
# `QBetaReebSinhParityReal`, step 5 of 5: `reeb_sinh_bar_odd_real`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaReebSinhParityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 reeb_sinh_bar_odd_real
-/


namespace QOU.BraidKnot


theorem reeb_sinh_bar_odd_real (k : ℝ) (η : ℝ) :
    Real.sinh (k * (-η)) = -Real.sinh (k * η) := by
  rw [mul_neg, Real.sinh_neg]


end QOU.BraidKnot
