import QOU.Transcendental.QCalculus.PhiBProdZeroIsolation.NumFactorZeroNeZero

/-!
# `PhiBProdZeroIsolation`, step 2 of 6: `denFactor_zero_ne_zero`

Split from `QOU.Transcendental.QCalculus.PhiBProdZeroIsolation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdZeroIsolation.lean`.

Archimedean step: T3 denFactor_zero_ne_zero
-/

open Complex Filter Topology Set
open QOU.MathlibExt.PhiBProd
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor
namespace QOU.QBeta.PhiBProdZeroIsolation

/-- Each denominator factor is nonzero at `z = 0` (modular-dual sign). -/
theorem denFactor_zero_ne_zero (b : ℂ) (hβ : 0 < (b ^ 2).im) (k : ℕ) :
    denFactor b 0 k ≠ 0 := by
  unfold denFactor
  have hns : 0 < Complex.normSq (b ^ 2) :=
    Complex.normSq_pos.mpr (fun h => by simp [h] at hβ)
  have hre : (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1) + 2 * (Real.pi : ℂ) * 0 / b).re
      = -(Real.pi * (b ^ 2).im * (2 * k + 1)) / Complex.normSq (b ^ 2) := by
    simp [Complex.add_re, Complex.div_re, Complex.mul_re, Complex.mul_im, Complex.normSq]
    ring
  have hnorm : ‖Complex.exp (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * 0 / b)‖ < 1 := by
    rw [Complex.norm_exp, hre]
    apply Real.exp_lt_one_iff.mpr
    have hnum : (0 : ℝ) < Real.pi * (b ^ 2).im * (2 * k + 1) := by positivity
    exact div_neg_of_neg_of_pos (by linarith) hns
  intro h
  have he : Complex.exp (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * 0 / b) = -1 := by linear_combination h
  rw [he] at hnorm; simp at hnorm

end QOU.QBeta.PhiBProdZeroIsolation
