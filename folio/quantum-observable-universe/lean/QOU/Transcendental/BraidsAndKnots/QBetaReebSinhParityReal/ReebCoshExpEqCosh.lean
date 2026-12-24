import QOU.Transcendental.BraidsAndKnots.QBetaReebSinhParityReal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.BraidsAndKnots.QBetaReebSinhParity

/-!
# `QBetaReebSinhParityReal`, step 2 of 5: `reebCosh_exp_eq_cosh`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaReebSinhParityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 reebCosh_exp_eq_cosh
-/


namespace QOU.BraidKnot


theorem reebCosh_exp_eq_cosh (k : ℤ) (η : ℝ) :
    reebCosh k (Real.exp η) = Real.cosh ((k : ℝ) * η) := by
  rw [reebCosh, Ring.inverse_eq_inv', ← div_eq_mul_inv,
    QOU.QInteger.ringZpow_eq_zpow, QOU.QInteger.ringZpow_eq_zpow]
  rw [Real.cosh_eq, exp_zpow_eq, exp_zpow_eq]
  push_cast
  ring_nf


end QOU.BraidKnot
