import QOU.Transcendental.MathlibExt.GaussianShearIntegral
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.Pi

/-!
# `GaussianShearIntegral`, step 2 of 3: `integral_cexp_neg_pi_mul_div_two`

Split from `QOU.Transcendental.MathlibExt.GaussianShearIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_cexp_neg_pi_mul_div_two
-/


namespace MathlibExt

open Complex Real MeasureTheory


/-- **`∫_ℝ e^{−πAu²/2} du = (2/A)^{1/2}`** for any complex `A` with `Re A > 0`.

`Re A = c+d ≥ 1` on the Whitehead chains, so the hypothesis is never binding
there; it is exactly the condition that makes the Gaussian converge. -/
theorem integral_cexp_neg_pi_mul_div_two {A : ℂ} (hA : 0 < A.re) :
    ∫ u : ℝ, Complex.exp (-((π : ℂ) * A / 2) * (u : ℂ) ^ 2)
      = (2 / A) ^ ((1 : ℂ) / 2) := by
  have hb : (0 : ℝ) < ((π : ℂ) * A / 2).re := by
    simp only [Complex.div_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.normSq_apply]
    norm_num
    positivity
  rw [integral_gaussian_complex hb]
  congr 1
  have hπ : (π : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
  have hAne : A ≠ 0 := by
    intro h; rw [h] at hA; simp at hA
  field_simp


end MathlibExt
