import QOU.Transcendental.QCalculus.PhiBProd.MultipliableNumFactor

/-!
# `PhiBProd`, step 18 of 22: `multipliable_denFactor`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T2 multipliable_denFactor
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

/-- The denominator (modular-dual) family is multipliable whenever
`Im b² > 0` (there `Re(−2πi/b²) < 0` as well — the `q̃` suppression). -/
theorem multipliable_denFactor (b z : ℂ) (hβ : 0 < (b ^ 2).im) :
    Multipliable (denFactor b z) := by
  have hE : ∀ k : ℕ, -((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * z / b
      = (-((Real.pi : ℂ) * I) / b ^ 2 + 2 * (Real.pi : ℂ) * z / b)
        + (k : ℂ) * (-(2 * (Real.pi : ℂ) * I) / b ^ 2) := by
    intro k; ring
  have hc : (-(2 * (Real.pi : ℂ) * I) / b ^ 2).re < 0 := by
    have h1 : (-(2 * (Real.pi : ℂ) * I) / b ^ 2).re
        = -(2 * Real.pi * (b ^ 2).im) / Complex.normSq (b ^ 2) := by
      simp [Complex.div_re, Complex.mul_re, Complex.mul_im, neg_div]
    have hns : 0 < Complex.normSq (b ^ 2) :=
      Complex.normSq_pos.mpr (fun h => by simp [h] at hβ)
    rw [h1]
    have hnum : (0 : ℝ) < 2 * Real.pi * (b ^ 2).im := by positivity
    exact div_neg_of_neg_of_pos (by linarith) hns
  have hsum := summable_norm_exp_arith
    (-((Real.pi : ℂ) * I) / b ^ 2 + 2 * (Real.pi : ℂ) * z / b)
    (-(2 * (Real.pi : ℂ) * I) / b ^ 2) hc
  have : Multipliable fun k : ℕ => 1 + Complex.exp
      ((-((Real.pi : ℂ) * I) / b ^ 2 + 2 * (Real.pi : ℂ) * z / b)
        + (k : ℂ) * (-(2 * (Real.pi : ℂ) * I) / b ^ 2)) :=
    multipliable_one_add_of_summable hsum
  refine this.congr fun k => ?_
  unfold denFactor
  rw [hE k]

end QOU.MathlibExt.PhiBProd
