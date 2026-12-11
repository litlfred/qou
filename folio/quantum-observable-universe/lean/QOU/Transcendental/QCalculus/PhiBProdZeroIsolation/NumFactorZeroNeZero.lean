import QOU.Transcendental.QCalculus.PhiBProdProductConvergence
import QOU.Transcendental.QCalculus.PhiBProdDivisor
import QOU.Transcendental.QCalculus.PhiBProdOrderNeTop
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Meromorphic.Order

/-!
# `PhiBProdZeroIsolation`, step 1 of 6: `numFactor_zero_ne_zero`

Split from `QOU.Transcendental.QCalculus.PhiBProdZeroIsolation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdZeroIsolation.lean`.

Archimedean step: T3 numFactor_zero_ne_zero
-/

open Complex Filter Topology Set
open QOU.MathlibExt.PhiBProd
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor
namespace QOU.QBeta.PhiBProdZeroIsolation

/-- Each numerator factor is nonzero at `z = 0`: the exponent's real part
`−π·Im(b²)·(2k+1) < 0`, so `‖exp‖ < 1 = ‖−1‖`. -/
theorem numFactor_zero_ne_zero (b : ℂ) (hβ : 0 < (b ^ 2).im) (k : ℕ) :
    numFactor b 0 k ≠ 0 := by
  unfold numFactor
  have hre : ((Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1) + 2 * (Real.pi : ℂ) * b * 0).re
      = -(Real.pi * (b ^ 2).im * (2 * k + 1)) := by
    simp [Complex.add_re, Complex.mul_re, Complex.mul_im]
  have hnorm : ‖Complex.exp ((Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * b * 0)‖ < 1 := by
    rw [Complex.norm_exp, hre]
    apply Real.exp_lt_one_iff.mpr
    have : (0 : ℝ) < Real.pi * (b ^ 2).im * (2 * k + 1) := by positivity
    linarith
  intro h
  have he : Complex.exp ((Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * b * 0) = -1 := by linear_combination h
  rw [he] at hnorm; simp at hnorm

end QOU.QBeta.PhiBProdZeroIsolation
