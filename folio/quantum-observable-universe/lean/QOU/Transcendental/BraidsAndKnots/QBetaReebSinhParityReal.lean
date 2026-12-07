import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.BraidsAndKnots.QBetaReebSinhParity

/-!
# Transcendental companion for `QOU.BraidsAndKnots.QBetaReebSinhParity`

Specialises the algebraic Laurent bar-parity identities of `QBetaReebSinhParity`
to `q = Real.exp η` (`Real.cosh`, `Real.sinh`) behind `QOU/Transcendental/`
(bean `qou-dk7p`).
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

theorem reebCosh_exp_eq_cosh (k : ℤ) (η : ℝ) :
    reebCosh k (Real.exp η) = Real.cosh ((k : ℝ) * η) := by
  unfold reebCosh
  rw [Real.cosh_eq, exp_zpow_eq, exp_zpow_eq]
  push_cast
  ring_nf

theorem reebSinh_exp_eq_sinh (k : ℤ) (η : ℝ) :
    reebSinh k (Real.exp η) = Real.sinh ((k : ℝ) * η) := by
  unfold reebSinh
  rw [Real.sinh_eq, exp_zpow_eq, exp_zpow_eq]
  push_cast
  ring_nf

theorem reeb_cosh_bar_even_real (k : ℝ) (η : ℝ) :
    Real.cosh (k * (-η)) = Real.cosh (k * η) := by
  rw [mul_neg, Real.cosh_neg]

theorem reeb_sinh_bar_odd_real (k : ℝ) (η : ℝ) :
    Real.sinh (k * (-η)) = -Real.sinh (k * η) := by
  rw [mul_neg, Real.sinh_neg]

end QOU.BraidKnot
