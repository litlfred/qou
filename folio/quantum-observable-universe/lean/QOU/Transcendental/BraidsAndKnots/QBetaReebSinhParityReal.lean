import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.BraidsAndKnots.QBetaReebSinhParity

/-!
# Transcendental companion for `QOU.BraidsAndKnots.QBetaReebSinhParity`

Specialises the algebraic Laurent bar-parity identities of `QBetaReebSinhParity`
to `q = Real.exp η` (`Real.cosh`, `Real.sinh`) behind `QOU/Transcendental/`
(bean `qou-dk7p`).

Archimedean step: T3 `exp_zpow_eq`. The remaining 4 statement(s) of this file are one per module in the `QBetaReebSinhParityReal/` chain; import `QOU.Transcendental.BraidsAndKnots.QBetaReebSinhParityReal.ReebSinhBarOddReal` for all of them.

-/

namespace QOU.BraidKnot

private theorem exp_zpow_eq (η : ℝ) (k : ℤ) :
    (Real.exp η) ^ k = Real.exp ((k : ℝ) * η) := by
  cases k with
  | ofNat n =>
    simp only [Int.ofNat_eq_coe, zpow_natCast, Int.cast_natCast]
    exact (Real.exp_nat_mul η n).symm
  | negSucc n =>
    rw [zpow_negSucc, ← Real.exp_nat_mul, ← Real.exp_neg]
    congr 1
    push_cast
    ring


end QOU.BraidKnot
