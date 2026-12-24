import QOU.Transcendental.BraidsAndKnots.QBetaReebSinhParityReal.ReebSinhExpEqSinh
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.BraidsAndKnots.QBetaReebSinhParity

/-!
# `QBetaReebSinhParityReal`, step 4 of 5: `reeb_cosh_bar_even_real`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaReebSinhParityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 reeb_cosh_bar_even_real
-/


namespace QOU.BraidKnot


theorem reeb_cosh_bar_even_real (k : ℝ) (η : ℝ) :
    Real.cosh (k * (-η)) = Real.cosh (k * η) := by
  rw [mul_neg, Real.cosh_neg]


end QOU.BraidKnot
