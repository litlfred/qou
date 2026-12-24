import QOU.Transcendental.BraidsAndKnots.QBetaReebSinhParityReal.ReebCoshExpEqCosh
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.BraidsAndKnots.QBetaReebSinhParity

/-!
# `QBetaReebSinhParityReal`, step 3 of 5: `reebSinh_exp_eq_sinh`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaReebSinhParityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 reebSinh_exp_eq_sinh
-/


namespace QOU.BraidKnot


theorem reebSinh_exp_eq_sinh (k : ℤ) (η : ℝ) :
    reebSinh k (Real.exp η) = Real.sinh ((k : ℝ) * η) := by
  rw [reebSinh, Ring.inverse_eq_inv', ← div_eq_mul_inv,
    QOU.QInteger.ringZpow_eq_zpow, QOU.QInteger.ringZpow_eq_zpow]
  rw [Real.sinh_eq, exp_zpow_eq, exp_zpow_eq]
  push_cast
  ring_nf


end QOU.BraidKnot
