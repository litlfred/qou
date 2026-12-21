import QOU.Transcendental.MathlibExt.GaussianShearIntegral.IntegralCexpNegPiMulDivTwo
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.Pi

/-!
# `GaussianShearIntegral`, step 3 of 3: `integral_vdv_step4`

Split from `QOU.Transcendental.MathlibExt.GaussianShearIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_vdv_step4
-/


namespace MathlibExt

open Complex Real MeasureTheory


/-- **The Step-4 Gaussian: `2^{−n/2}·(2/A)^{1/2}`**, for every `n` and every
complex `A` with `Re A > 0`.

Stated as the iterated integral (`v` first, then `u`) — see the file header on
what that does and does not claim.  Note there is no rank restriction and no
`erfc`: with the signs of the Taylor expansion restored, the transverse
integrals are complete Gaussians and the whole thing is elementary. -/
theorem integral_vdv_step4 (n : ℕ) {A : ℂ} (hA : 0 < A.re) :
    (∫ u : ℝ, ∫ v : Fin n → ℝ,
        Complex.exp (-(π : ℂ) *
          (A * (u : ℂ) ^ 2 / 2 + 2 * ∑ j, ((v j : ℂ) + (u : ℂ) / 2) ^ 2)))
      = (((Real.sqrt 2)⁻¹ : ℝ) : ℂ) ^ n * (2 / A) ^ ((1 : ℂ) / 2) := by
  have hinner : ∀ u : ℝ,
      (∫ v : Fin n → ℝ, Complex.exp (-(π : ℂ) *
          (A * (u : ℂ) ^ 2 / 2 + 2 * ∑ j, ((v j : ℂ) + (u : ℂ) / 2) ^ 2)))
        = Complex.exp (-((π : ℂ) * A / 2) * (u : ℂ) ^ 2)
            * (((Real.sqrt 2)⁻¹ : ℝ) : ℂ) ^ n := by
    intro u
    have hfac : ∀ v : Fin n → ℝ,
        Complex.exp (-(π : ℂ) *
            (A * (u : ℂ) ^ 2 / 2 + 2 * ∑ j, ((v j : ℂ) + (u : ℂ) / 2) ^ 2))
          = Complex.exp (-((π : ℂ) * A / 2) * (u : ℂ) ^ 2) *
              ∏ j, Complex.exp (-(2 * (π : ℂ)) * ((v j : ℂ) + ((u / 2 : ℝ) : ℂ)) ^ 2) := by
      intro v
      rw [← Complex.exp_sum, ← Complex.exp_add]
      congr 1
      push_cast
      rw [← Finset.mul_sum]
      ring
    simp_rw [hfac]
    rw [integral_const_mul]
    congr 1
    rw [integral_fintype_prod_volume_eq_pow (fun w : ℝ =>
      Complex.exp (-(2 * (π : ℂ)) * ((w : ℂ) + ((u / 2 : ℝ) : ℂ)) ^ 2))]
    rw [integral_cexp_two_pi_sq_shift (u / 2)]
    simp
  simp_rw [hinner]
  rw [integral_mul_const, integral_cexp_neg_pi_mul_div_two hA, mul_comm]


end MathlibExt
