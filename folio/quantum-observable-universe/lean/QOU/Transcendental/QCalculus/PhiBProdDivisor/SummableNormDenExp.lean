import QOU.Transcendental.QCalculus.PhiBProdDivisor.SummableNormNumExp

/-!
# `PhiBProdDivisor`, step 2 of 5: `summable_norm_denExp`

Split from `QOU.Transcendental.QCalculus.PhiBProdDivisor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProdDivisor.lean`.

Archimedean step: T2 summable_norm_denExp
-/

open Complex
open QOU.MathlibExt.PhiBProd
namespace QOU.QBeta.PhiBProdDivisor

/-- Summability of the denominator (modular-dual) factor exponentials' norms
(`Re(−2πi/b²) < 0` on the branch). -/
theorem summable_norm_denExp (b z : ℂ) (hβ : 0 < (b ^ 2).im) :
    Summable (fun k : ℕ =>
      ‖Complex.exp (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1)
        + 2 * (Real.pi : ℂ) * z / b)‖) := by
  have hc : (-(2 * (Real.pi : ℂ) * I) / b ^ 2).re < 0 := by
    have h1 : (-(2 * (Real.pi : ℂ) * I) / b ^ 2).re
        = -(2 * Real.pi * (b ^ 2).im) / Complex.normSq (b ^ 2) := by
      simp [Complex.div_re, Complex.mul_re, Complex.mul_im, neg_div]
    have hns : 0 < Complex.normSq (b ^ 2) :=
      Complex.normSq_pos.mpr (fun h => by simp [h] at hβ)
    rw [h1]; have : (0 : ℝ) < 2 * Real.pi * (b ^ 2).im := by positivity
    exact div_neg_of_neg_of_pos (by linarith) hns
  have hnorm : (fun k : ℕ =>
      ‖Complex.exp (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1) + 2 * (Real.pi : ℂ) * z / b)‖)
      = fun k => Real.exp (-((Real.pi : ℂ) * I) / b ^ 2 + 2 * (Real.pi : ℂ) * z / b).re
          * Real.exp (-(2 * (Real.pi : ℂ) * I) / b ^ 2).re ^ k := by
    funext k
    rw [show -((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1) + 2 * (Real.pi : ℂ) * z / b
        = (-((Real.pi : ℂ) * I) / b ^ 2 + 2 * (Real.pi : ℂ) * z / b)
          + (k : ℂ) * (-(2 * (Real.pi : ℂ) * I) / b ^ 2) from by ring, Complex.norm_exp]
    have hre : ((-((Real.pi : ℂ) * I) / b ^ 2 + 2 * (Real.pi : ℂ) * z / b)
        + (k : ℂ) * (-(2 * (Real.pi : ℂ) * I) / b ^ 2)).re
        = (-((Real.pi : ℂ) * I) / b ^ 2 + 2 * (Real.pi : ℂ) * z / b).re
          + (k : ℝ) * (-(2 * (Real.pi : ℂ) * I) / b ^ 2).re := by
      simp [Complex.add_re, Complex.mul_re, Complex.natCast_re, Complex.natCast_im]
    rw [hre, Real.exp_add, Real.exp_nat_mul]
  rw [hnorm]
  exact (summable_geometric_of_lt_one (Real.exp_pos _).le
    (Real.exp_lt_one_iff.mpr hc)).mul_left _

end QOU.QBeta.PhiBProdDivisor
