import QOU.Transcendental.QCalculus.PhiBProd.SummableNormExpArith

/-!
# `PhiBProd`, step 17 of 22: `multipliable_numFactor`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T2 multipliable_numFactor
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

/-- The numerator family is multipliable whenever `Im b² > 0`. -/
theorem multipliable_numFactor (b z : ℂ) (hβ : 0 < (b ^ 2).im) :
    Multipliable (numFactor b z) := by
  have hE : ∀ k : ℕ, (Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * b * z
      = ((Real.pi : ℂ) * I * b ^ 2 + 2 * (Real.pi : ℂ) * b * z)
        + (k : ℂ) * (2 * (Real.pi : ℂ) * I * b ^ 2) := by
    intro k; ring
  have hc : (2 * (Real.pi : ℂ) * I * b ^ 2).re < 0 := by
    have : (2 * (Real.pi : ℂ) * I * b ^ 2).re
        = -(2 * Real.pi * (b ^ 2).im) := by
      simp [Complex.mul_re, Complex.mul_im]
    rw [this]
    have hπ : (0 : ℝ) < 2 * Real.pi * (b ^ 2).im := by positivity
    linarith
  have hsum := summable_norm_exp_arith
    ((Real.pi : ℂ) * I * b ^ 2 + 2 * (Real.pi : ℂ) * b * z)
    (2 * (Real.pi : ℂ) * I * b ^ 2) hc
  have : Multipliable fun k : ℕ => 1 + Complex.exp
      (((Real.pi : ℂ) * I * b ^ 2 + 2 * (Real.pi : ℂ) * b * z)
        + (k : ℂ) * (2 * (Real.pi : ℂ) * I * b ^ 2)) :=
    multipliable_one_add_of_summable hsum
  refine this.congr fun k => ?_
  unfold numFactor
  rw [hE k]

end QOU.MathlibExt.PhiBProd
